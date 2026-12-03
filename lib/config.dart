/// Të dhënat e aplikacionit dhe linqet e DeutscheMania.
const kAppName = 'Der Die Das';
const kPackageId = 'com.deutschemania.derdiedas';
const kStoreUrl = 'https://play.google.com/store/apps/details?id=$kPackageId';

const kYoutube = 'https://www.youtube.com/@Deutsche-mania';
const kInstagram = 'https://www.instagram.com/deutschemania';
const kTiktok = 'https://www.tiktok.com/@deutschemania';
const kEmail = 'deutschemania@gmail.com';

// ---------- Unity Ads ----------
const kUnityGameIdAndroid = '800487388';
const kBannerPlacement = 'BP_Banner_Android';
const kInterstitialPlacement = 'BP_Interstitial_Android';
const kRewardedPlacement = 'BP_Rewarded_Android';

/// Interstitial pas çdo kaq lojërash të përfunduara.
const kRoundsPerInterstitial = 3;

/// TEST MODE: Unity shfaq vetëm reklama prove (pa të ardhura, pa rrezik për llogarinë).
/// Për versionin final në Play Store ndërtoje me:
///   flutter build appbundle --release --dart-define=ADS_TEST_MODE=false
/// (ose në GitHub: Actions → Build Android → Run workflow → "Production ads" = true).
const kAdsTestMode = bool.fromEnvironment('ADS_TEST_MODE', defaultValue: true);

const kPrivacyPolicyUrl =
    'https://fmulaki.github.io/der-die-das/privacy-policy.html';
