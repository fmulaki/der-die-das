import 'package:flutter/material.dart';

import '../config.dart';
import '../services/app_state.dart';
import '../services/ads.dart';
import '../services/consent.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'how_to_screen.dart';
import 'privacy_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _confirmReset(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Reset statistics?'),
        content: const Text(
            'This deletes your best scores, daily streak and mistakes list. It cannot be undone.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(c, false),
              child: const Text('Cancel')),
          FilledButton(
              style: FilledButton.styleFrom(
                  backgroundColor: kDie, minimumSize: const Size(0, 44)),
              onPressed: () => Navigator.pop(c, true),
              child: const Text('Delete')),
        ],
      ),
    );
    if (ok == true) {
      await app.resetStats();
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('Statistics reset.')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListenableBuilder(
        listenable: app,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.only(bottom: 28),
          children: [
            const _Header('Game'),
            SwitchListTile(
              title: const Text('Sound'),
              secondary: const Icon(Icons.volume_up_rounded),
              value: app.sound,
              onChanged: (v) => app.sound = v,
            ),
            SwitchListTile(
              title: const Text('Vibration'),
              secondary: const Icon(Icons.vibration_rounded),
              value: app.vibration,
              onChanged: (v) => app.vibration = v,
            ),
            SwitchListTile(
              title: const Text('Show English meaning'),
              secondary: const Icon(Icons.translate_rounded),
              value: app.showTranslation,
              onChanged: (v) => app.showTranslation = v,
            ),
            ListTile(
              leading: const Icon(Icons.speed_rounded),
              title: const Text('Speed'),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 10),
                child: SegmentedButton<Difficulty>(
                  showSelectedIcon: false,
                  segments: [
                    for (final d in Difficulty.values)
                      ButtonSegment(value: d, label: Text(d.label)),
                  ],
                  selected: {app.difficulty},
                  onSelectionChanged: (s) => app.difficulty = s.first,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.dark_mode_rounded),
              title: const Text('Theme'),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 10),
                child: SegmentedButton<ThemeMode>(
                  showSelectedIcon: false,
                  segments: const [
                    ButtonSegment(
                        value: ThemeMode.system, label: Text('System')),
                    ButtonSegment(value: ThemeMode.light, label: Text('Light')),
                    ButtonSegment(value: ThemeMode.dark, label: Text('Dark')),
                  ],
                  selected: {app.themeMode},
                  onSelectionChanged: (s) => app.themeMode = s.first,
                ),
              ),
            ),
            const _Header('DeutscheMania'),
            ListTile(
              leading: const Icon(Icons.smart_display_rounded),
              title: const Text('YouTube'),
              subtitle: const Text('@Deutsche-mania'),
              onTap: () => openLink(context, kYoutube),
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt_rounded),
              title: const Text('Instagram'),
              subtitle: const Text('@deutschemania'),
              onTap: () => openLink(context, kInstagram),
            ),
            ListTile(
              leading: const Icon(Icons.music_note_rounded),
              title: const Text('TikTok'),
              subtitle: const Text('@deutschemania'),
              onTap: () => openLink(context, kTiktok),
            ),
            ListTile(
              leading: const Icon(Icons.mail_rounded),
              title: const Text('Contact us'),
              subtitle: const Text(kEmail),
              onTap: () => openLink(context,
                  'mailto:$kEmail?subject=${Uri.encodeComponent('Der Die Das')}'),
            ),
            ListTile(
              leading: const Icon(Icons.star_rounded),
              title: const Text('Rate the app'),
              onTap: () => openLink(context, kStoreUrl),
            ),
            const _Header('More'),
            ListTile(
              leading: const Icon(Icons.help_outline_rounded),
              title: const Text('How to play'),
              onTap: () => go(context, const HowToScreen()),
            ),
            ListTile(
              leading: const Icon(Icons.privacy_tip_outlined),
              title: const Text('Privacy policy'),
              onTap: () => go(context, const PrivacyScreen()),
            ),
            if (Ads.supported)
              ListTile(
                leading: const Icon(Icons.manage_accounts_outlined),
                title: const Text('Privacy choices'),
                subtitle: Text(switch (app.adsConsent) {
                  true => 'Personalised ads: allowed',
                  false => 'Personalised ads: off',
                  null => 'Choose how ads use your data',
                }),
                onTap: () => changeConsent(context),
              ),
            ListTile(
              leading: const Icon(Icons.delete_outline_rounded, color: kDie),
              title:
                  const Text('Reset statistics', style: TextStyle(color: kDie)),
              onTap: () => _confirmReset(context),
            ),
            ListTile(
              leading: const Icon(Icons.info_outline_rounded),
              title: const Text('Version'),
              subtitle: kAdsTestMode && Ads.supported
                  ? const Text('Ads: test mode')
                  : null,
              trailing: Text(app.version),
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 22, 20, 6),
        child: Text(text,
            style: TextStyle(
                fontWeight: FontWeight.w800,
                color: Theme.of(context).colorScheme.primary)),
      );
}
