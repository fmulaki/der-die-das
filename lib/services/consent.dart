import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../config.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'ads.dart';
import 'app_state.dart';

/// Vendet ku vlen GDPR (BE + EEA) + Mbretëria e Bashkuar (UK GDPR) dhe Zvicra.
const _gdprCountries = {
  'AT', 'BE', 'BG', 'HR', 'CY', 'CZ', 'DK', 'EE', 'FI', 'FR', 'DE', 'GR', //
  'HU', 'IE', 'IT', 'LV', 'LT', 'LU', 'MT', 'NL', 'PL', 'PT', 'RO', 'SK',
  'SI', 'ES', 'SE', 'IS', 'LI', 'NO', 'GB', 'CH',
};

/// Zonat orare të Europës (për telefonat pa vend në gjuhë, p.sh. "en").
const _europeTimeZones = {'CET', 'CEST', 'EET', 'EEST', 'WET', 'WEST', 'BST'};

/// A duhet të pyetet përdoruesi për miratimin GDPR?
/// Aplikacioni nuk përdor internet për vendndodhjen: shikohet vendi i gjuhës
/// së telefonit dhe zona orare. Në rast dyshimi, pyetet (më e sigurta).
bool get userMayBeInEurope {
  final countries = ui.PlatformDispatcher.instance.locales
      .map((l) => l.countryCode?.toUpperCase())
      .whereType<String>()
      .toList();
  if (countries.any(_gdprCountries.contains)) return true;
  if (_europeTimeZones.contains(DateTime.now().timeZoneName)) return true;
  // Pa vend fare në gjuhë → nuk e dimë → pyet.
  return countries.isEmpty;
}

/// Thirret një herë pas hapjes së aplikacionit.
/// Në Europë, kërkon miratimin para se të nisë Unity Ads.
Future<void> runConsentFlow(BuildContext context) async {
  if (!Ads.supported) return;
  if (app.adsConsent == null && userMayBeInEurope) {
    final choice = await showConsentDialog(context, dismissible: false);
    app.adsConsent = choice ?? false;
  }
  await Ads.init();
}

/// Dialogu i miratimit. Të dy zgjedhjet kanë të njëjtën peshë (kërkesë e GDPR).
/// Kthen true (pranoi), false (refuzoi) ose null (u mbyll).
Future<bool?> showConsentDialog(BuildContext context,
    {bool dismissible = true}) {
  return showDialog<bool>(
    context: context,
    barrierDismissible: dismissible,
    builder: (c) => PopScope(
      canPop: dismissible,
      child: AlertDialog(
        icon: const Icon(Icons.privacy_tip_outlined, color: kBrand, size: 36),
        title: const Text('Your privacy'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Der Die Das is free thanks to ads from Unity Ads. '
                  'Unity and its partners can use your device\'s advertising ID '
                  'and similar data to show ads that are more relevant to you '
                  'and to measure them.'),
              const SizedBox(height: 10),
              const Text(
                  'If you decline, you will still see ads, but they will not be '
                  'personalised. The game works exactly the same either way.'),
              const SizedBox(height: 10),
              const Text('You can change your choice at any time in Settings → '
                  'Privacy choices.'),
              TextButton(
                style: TextButton.styleFrom(padding: EdgeInsets.zero),
                onPressed: () => openLink(c, kPrivacyPolicyUrl),
                child: const Text('Read the privacy policy'),
              ),
            ],
          ),
        ),
        actionsAlignment: MainAxisAlignment.spaceBetween,
        actions: [
          OutlinedButton(
            style: OutlinedButton.styleFrom(minimumSize: const Size(0, 44)),
            onPressed: () => Navigator.pop(c, false),
            child: const Text('Decline'),
          ),
          OutlinedButton(
            style: OutlinedButton.styleFrom(minimumSize: const Size(0, 44)),
            onPressed: () => Navigator.pop(c, true),
            child: const Text('Accept'),
          ),
        ],
      ),
    ),
  );
}

/// Nga Cilësimet: ndrysho zgjedhjen dhe njofto Unity menjëherë.
Future<void> changeConsent(BuildContext context) async {
  final choice = await showConsentDialog(context);
  if (choice == null) return;
  app.adsConsent = choice;
  await Ads.updateConsent();
  if (context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(choice
            ? 'Personalised ads allowed.'
            : 'Personalised ads turned off.')));
  }
}
