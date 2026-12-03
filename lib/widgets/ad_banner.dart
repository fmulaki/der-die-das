import 'package:flutter/material.dart';
import 'package:unity_ads_plugin/unity_ads_plugin.dart';

import '../config.dart';
import '../services/ads.dart';

/// Banner në fund të ekranit (përdoret si `Scaffold.bottomNavigationBar`,
/// që të mos mbulojë kurrë përmbajtjen).
///
/// Madhësia zgjidhet sipas gjerësisë së ekranit (320×50, 468×60 ose 728×90).
/// Derisa reklama të ngarkohet, ose kur nuk ka internet, nuk zë asnjë vend.
/// Nuk përdoret gjatë lojës, që të mos ketë klikime aksidentale pranë butonave.
class AdBanner extends StatefulWidget {
  const AdBanner({super.key});

  @override
  State<AdBanner> createState() => _AdBannerState();
}

class _AdBannerState extends State<AdBanner> {
  bool _loaded = false;
  bool _failed = false;
  int _attempt = 0;

  BannerSize _sizeFor(double width) {
    if (width >= 728) return BannerSize.leaderboard;
    if (width >= 468) return BannerSize.iabStandard;
    return BannerSize.standard;
  }

  void _onFailed() {
    if (!mounted) return;
    setState(() {
      _failed = true;
      _loaded = false;
    });
    // Riprovo pas 1 minute (p.sh. kur kthehet interneti).
    Future.delayed(const Duration(minutes: 1), () {
      if (!mounted) return;
      setState(() {
        _failed = false;
        _attempt++;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!Ads.supported) return const SizedBox.shrink();
    return ValueListenableBuilder<bool>(
      valueListenable: Ads.ready,
      builder: (context, ready, _) {
        if (!ready || _failed) return const SizedBox.shrink();
        final size = _sizeFor(MediaQuery.sizeOf(context).width);
        final h = size.height.toDouble();
        return SafeArea(
          top: false,
          child: ClipRect(
            child: AnimatedSize(
              duration: const Duration(milliseconds: 200),
              child: SizedBox(
                // 1 px derisa të ngarkohet: banner-i duhet të ekzistojë që të
                // ngarkohet, por nuk shtyn përmbajtjen.
                height: _loaded ? h + 8 : 1,
                child: OverflowBox(
                  alignment: Alignment.topCenter,
                  maxHeight: h + 8,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Center(
                      child: UnityBannerAd(
                        key: ValueKey(_attempt),
                        placementId: kBannerPlacement,
                        size: size,
                        onLoad: (_) {
                          if (mounted) setState(() => _loaded = true);
                        },
                        onFailed: (_, error, message) {
                          debugPrint('Unity banner failed: $error $message');
                          _onFailed();
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
