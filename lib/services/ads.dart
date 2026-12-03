import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:unity_ads_plugin/unity_ads_plugin.dart';

import '../config.dart';
import 'app_state.dart';

/// Reklamat me Unity Ads (banner, interstitial, rewarded).
///
/// Rregullat:
/// - Asnjë thirrje këtu nuk e bllokon lojën: pa internet ose pa reklamë,
///   loja vazhdon normalisht (reklama thjesht nuk shfaqet).
/// - Unity nuk inicializohet para se përdoruesi në Europë të ketë zgjedhur
///   miratimin GDPR (shiko ConsentGate në main.dart).
class Ads {
  Ads._();

  /// Vetëm Android (Game ID është për Android).
  static bool get supported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  /// true kur Unity Ads është inicializuar.
  static final ValueNotifier<bool> ready = ValueNotifier(false);

  /// true kur një reklamë rewarded është gati për t'u shfaqur.
  static final ValueNotifier<bool> rewardedReady = ValueNotifier(false);

  static bool _initStarted = false;
  static bool _interstitialReady = false;
  static bool _showing = false;
  static int _roundsSinceAd = 0;
  static final Map<String, int> _retries = {};

  // ---------- Inicializimi ----------
  static Future<void> init() async {
    if (!supported || _initStarted) return;
    _initStarted = true;
    try {
      await _applyConsent();
      await UnityAds.init(
        gameId: kUnityGameIdAndroid,
        testMode: kAdsTestMode,
        onComplete: () {
          ready.value = true;
          _loadInterstitial();
          _loadRewarded();
        },
        onFailed: (error, message) {
          debugPrint('Unity Ads init failed: $error $message');
          _initStarted = false;
          // P.sh. pa internet: provo përsëri më vonë, pa e shqetësuar përdoruesin.
          Future.delayed(const Duration(minutes: 1), init);
        },
      );
    } catch (e) {
      debugPrint('Unity Ads init error: $e');
      _initStarted = false;
    }
  }

  /// Dërgon zgjedhjen GDPR te Unity. Thirret para init dhe sa herë ndryshon.
  static Future<void> _applyConsent() async {
    final c = app.adsConsent;
    if (c == null) return; // jashtë EEA ose ende pa zgjedhje
    try {
      await UnityAds.setPrivacyConsent(PrivacyConsentType.gdpr, c);
    } catch (e) {
      debugPrint('Unity Ads consent error: $e');
    }
  }

  static Future<void> updateConsent() async {
    if (!supported) return;
    await _applyConsent();
    if (!_initStarted) await init();
  }

  // ---------- Ngarkimi me riprovim ----------
  static void _load(String placement, void Function(bool ok) done) {
    if (!ready.value) return;
    try {
      UnityAds.load(
        placementId: placement,
        onComplete: (_) {
          _retries[placement] = 0;
          done(true);
        },
        onFailed: (_, error, message) {
          debugPrint('Unity Ads load failed ($placement): $error $message');
          done(false);
          // Pritje që rritet: 15s, 30s, 60s ... deri në 5 min.
          final n = (_retries[placement] ?? 0) + 1;
          _retries[placement] = n;
          final secs = (15 * (1 << (n - 1))).clamp(15, 300);
          Future.delayed(Duration(seconds: secs), () => _load(placement, done));
        },
      );
    } catch (e) {
      debugPrint('Unity Ads load error: $e');
      done(false);
    }
  }

  static void _loadInterstitial() =>
      _load(kInterstitialPlacement, (ok) => _interstitialReady = ok);

  static void _loadRewarded() =>
      _load(kRewardedPlacement, (ok) => rewardedReady.value = ok);

  /// Shfaq një reklamë video. Kthen true vetëm nëse u pa deri në fund.
  /// Nëse reklama nuk nis brenda 5 sekondave, kthen false (loja vazhdon).
  static Future<bool> _show(String placement) {
    final done = Completer<bool>();
    var started = false;
    void finish(bool v) {
      if (!done.isCompleted) done.complete(v);
    }

    _showing = true;
    try {
      UnityAds.showVideoAd(
        placementId: placement,
        onStart: (_) => started = true,
        onComplete: (_) => finish(true),
        onSkipped: (_) => finish(false),
        onFailed: (_, error, message) {
          debugPrint('Unity Ads show failed ($placement): $error $message');
          finish(false);
        },
      );
    } catch (e) {
      debugPrint('Unity Ads show error: $e');
      finish(false);
    }
    Future.delayed(const Duration(seconds: 5), () {
      if (!started) finish(false);
    });
    return done.future.whenComplete(() => _showing = false);
  }

  // ---------- Interstitial ----------
  /// Thirret kur mbaron një lojë.
  static void roundCompleted() => _roundsSinceAd++;

  /// Thirret vetëm në pushime natyrale (kur përdoruesi largohet nga ekrani i
  /// rezultatit). Shfaq interstitial pas çdo [kRoundsPerInterstitial] lojërash,
  /// nëse është gati. Përndryshe kthehet menjëherë.
  static Future<void> maybeShowInterstitial() async {
    if (!supported ||
        !ready.value ||
        _showing ||
        !_interstitialReady ||
        _roundsSinceAd < kRoundsPerInterstitial) {
      return;
    }
    _interstitialReady = false;
    _roundsSinceAd = 0;
    await _show(kInterstitialPlacement);
    _loadInterstitial();
  }

  // ---------- Rewarded ----------
  /// Shfaq reklamën rewarded. Kthen true nëse përdoruesi e meriton shpërblimin.
  static Future<bool> showRewarded() async {
    if (!supported || !ready.value || _showing || !rewardedReady.value) {
      return false;
    }
    rewardedReady.value = false;
    final ok = await _show(kRewardedPlacement);
    // Pas një reklame rewarded, mos shfaq menjëherë edhe një interstitial.
    if (ok) _roundsSinceAd = 0;
    _loadRewarded();
    return ok;
  }
}
