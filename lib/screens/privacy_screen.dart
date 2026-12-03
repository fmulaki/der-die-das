import 'package:flutter/material.dart';

import '../config.dart';
import '../widgets/common.dart';

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const h = TextStyle(fontSize: 18, fontWeight: FontWeight.w800);
    return Scaffold(
      appBar: AppBar(title: const Text('Privacy')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(22, 8, 22, 32),
        children: [
          const Text('Privacy policy – Der Die Das', style: h),
          const SizedBox(height: 10),
          const Text(
              'Der Die Das by DeutscheMania is free and shows ads from Unity Ads. '
              'We (DeutscheMania) do not collect or store any personal data ourselves.'),
          const SizedBox(height: 16),
          const Text('Stored on your device', style: h),
          const SizedBox(height: 6),
          const Text(
              'Your best scores, daily streak, missed words, settings and your privacy choice are stored only on your device. '
              'They are deleted when you uninstall the app. "Reset statistics" deletes your game data.'),
          const SizedBox(height: 16),
          const Text('Ads (Unity Ads)', style: h),
          const SizedBox(height: 6),
          const Text(
              'To show and measure ads, Unity Ads collects data such as your device\'s advertising ID, IP address, device model, '
              'operating system and how you interact with ads. In the EU/EEA, the UK and Switzerland we ask for your consent '
              'before ads are personalised. If you decline, ads are still shown but not personalised.'),
          const SizedBox(height: 6),
          const Text(
              'You can change your choice at any time in Settings → Privacy choices, and reset or delete your advertising ID in '
              'your Android settings (Settings → Privacy → Ads).'),
          TextButton(
            style: TextButton.styleFrom(
                padding: EdgeInsets.zero, alignment: Alignment.centerLeft),
            onPressed: () => openLink(context,
                'https://unity.com/legal/game-player-and-app-user-privacy-policy'),
            child: const Text('Unity privacy policy'),
          ),
          const SizedBox(height: 10),
          const Text('No accounts', style: h),
          const SizedBox(height: 6),
          const Text(
              'The app needs no account and has no in-app purchases. Rewarded ads are always optional.'),
          const SizedBox(height: 16),
          const Text('Links', style: h),
          const SizedBox(height: 6),
          const Text(
              'When you open YouTube, Instagram, TikTok or email from the app, those services have their own privacy policies.'),
          const SizedBox(height: 16),
          const Text('Contact', style: h),
          const SizedBox(height: 6),
          const Text('Questions: $kEmail'),
          TextButton(
            style: TextButton.styleFrom(
                padding: EdgeInsets.zero, alignment: Alignment.centerLeft),
            onPressed: () => openLink(context, kPrivacyPolicyUrl),
            child: const Text('Full privacy policy online'),
          ),
        ],
      ),
    );
  }
}
