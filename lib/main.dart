import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/01_splash_screen.dart';
import 'screens/02_onboarding_one_screen.dart';
import 'screens/03_onboarding_two_screen.dart';
import 'screens/04_home_dashboard_screen.dart';
import 'screens/05_text_captcha_screen.dart';
import 'screens/06_image_captcha_screen.dart';
import 'screens/07_math_captcha_screen.dart';
import 'screens/08_slider_puzzle_screen.dart';
import 'screens/09_audio_captcha_screen.dart';
import 'screens/10_speed_rush_screen.dart';
import 'screens/11_practice_arena_screen.dart';
import 'screens/12_daily_streak_screen.dart';
import 'screens/13_leaderboard_screen.dart';
import 'screens/14_achievements_screen.dart';
import 'screens/15_analytics_screen.dart';
import 'screens/16_theme_shop_screen.dart';
import 'screens/17_history_log_screen.dart';
import 'screens/18_notifications_screen.dart';
import 'screens/19_profile_screen.dart';
import 'screens/20_edit_profile_screen.dart';
import 'screens/21_security_2fa_screen.dart';
import 'screens/22_settings_screen.dart';
import 'screens/23_help_faq_screen.dart';
import 'screens/24_about_app_screen.dart';

void main() => runApp(const CaptchaProApp());

class CaptchaProApp extends StatelessWidget {
  const CaptchaProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CaptchaPro',
      debugShowCheckedModeBanner: true,
      theme: AppTheme.light(),
      home: const MainShell(),
      routes: {
        '/01_splash_screen': (_) => const SplashScreen(),
        '/02_onboarding_one_screen': (_) => const OnboardingOneScreen(),
        '/03_onboarding_two_screen': (_) => const OnboardingTwoScreen(),
        '/04_home_dashboard_screen': (_) => const HomeDashboardScreen(),
        '/05_text_captcha_screen': (_) => const TextCaptchaScreen(),
        '/06_image_captcha_screen': (_) => const ImageCaptchaScreen(),
        '/07_math_captcha_screen': (_) => const MathCaptchaScreen(),
        '/08_slider_puzzle_screen': (_) => const SliderPuzzleScreen(),
        '/09_audio_captcha_screen': (_) => const AudioCaptchaScreen(),
        '/10_speed_rush_screen': (_) => const SpeedRushScreen(),
        '/11_practice_arena_screen': (_) => const PracticeArenaScreen(),
        '/12_daily_streak_screen': (_) => const DailyStreakScreen(),
        '/13_leaderboard_screen': (_) => const LeaderboardScreen(),
        '/14_achievements_screen': (_) => const AchievementsScreen(),
        '/15_analytics_screen': (_) => const AnalyticsScreen(),
        '/16_theme_shop_screen': (_) => const ThemeShopScreen(),
        '/17_history_log_screen': (_) => const HistoryLogScreen(),
        '/18_notifications_screen': (_) => const NotificationsScreen(),
        '/19_profile_screen': (_) => const ProfileScreen(),
        '/20_edit_profile_screen': (_) => const EditProfileScreen(),
        '/21_security_2fa_screen': (_) => const SecurityTwoFaScreen(),
        '/22_settings_screen': (_) => const SettingsScreen(),
        '/23_help_faq_screen': (_) => const HelpFaqScreen(),
        '/24_about_app_screen': (_) => const AboutAppScreen(),
      },
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _idx = 0;

  final _pages = const [
    HomeDashboardScreen(),
    TextCaptchaScreen(),
    SpeedRushScreen(),
    LeaderboardScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: AppTheme.primary),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text('CaptchaPro 24', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                  Text('All 24 Animated Screens', style: TextStyle(color: Colors.white70)),
                ],
              ),
            ),
              ListTile(leading: const Icon(Icons.layers), title: const Text('CaptchaPro'), onTap: () { Navigator.pop(context); Navigator.pushNamed(context, '/01_splash_screen'); }),
              ListTile(leading: const Icon(Icons.layers), title: const Text('Welcome to CaptchaPro'), onTap: () { Navigator.pop(context); Navigator.pushNamed(context, '/02_onboarding_one_screen'); }),
              ListTile(leading: const Icon(Icons.layers), title: const Text('Daily XP & Streaks'), onTap: () { Navigator.pop(context); Navigator.pushNamed(context, '/03_onboarding_two_screen'); }),
              ListTile(leading: const Icon(Icons.layers), title: const Text('CaptchaPro Home'), onTap: () { Navigator.pop(context); Navigator.pushNamed(context, '/04_home_dashboard_screen'); }),
              ListTile(leading: const Icon(Icons.layers), title: const Text('Text Captcha'), onTap: () { Navigator.pop(context); Navigator.pushNamed(context, '/05_text_captcha_screen'); }),
              ListTile(leading: const Icon(Icons.layers), title: const Text('Image Grid Captcha'), onTap: () { Navigator.pop(context); Navigator.pushNamed(context, '/06_image_captcha_screen'); }),
              ListTile(leading: const Icon(Icons.layers), title: const Text('Math Captcha'), onTap: () { Navigator.pop(context); Navigator.pushNamed(context, '/07_math_captcha_screen'); }),
              ListTile(leading: const Icon(Icons.layers), title: const Text('Slider Puzzle'), onTap: () { Navigator.pop(context); Navigator.pushNamed(context, '/08_slider_puzzle_screen'); }),
              ListTile(leading: const Icon(Icons.layers), title: const Text('Audio Captcha'), onTap: () { Navigator.pop(context); Navigator.pushNamed(context, '/09_audio_captcha_screen'); }),
              ListTile(leading: const Icon(Icons.layers), title: const Text('60s Speed Rush'), onTap: () { Navigator.pop(context); Navigator.pushNamed(context, '/10_speed_rush_screen'); }),
              ListTile(leading: const Icon(Icons.layers), title: const Text('Practice Arena'), onTap: () { Navigator.pop(context); Navigator.pushNamed(context, '/11_practice_arena_screen'); }),
              ListTile(leading: const Icon(Icons.layers), title: const Text('Daily Streak'), onTap: () { Navigator.pop(context); Navigator.pushNamed(context, '/12_daily_streak_screen'); }),
              ListTile(leading: const Icon(Icons.layers), title: const Text('Leaderboard'), onTap: () { Navigator.pop(context); Navigator.pushNamed(context, '/13_leaderboard_screen'); }),
              ListTile(leading: const Icon(Icons.layers), title: const Text('Achievements'), onTap: () { Navigator.pop(context); Navigator.pushNamed(context, '/14_achievements_screen'); }),
              ListTile(leading: const Icon(Icons.layers), title: const Text('Performance Stats'), onTap: () { Navigator.pop(context); Navigator.pushNamed(context, '/15_analytics_screen'); }),
              ListTile(leading: const Icon(Icons.layers), title: const Text('Theme & Avatar Shop'), onTap: () { Navigator.pop(context); Navigator.pushNamed(context, '/16_theme_shop_screen'); }),
              ListTile(leading: const Icon(Icons.layers), title: const Text('Solve History'), onTap: () { Navigator.pop(context); Navigator.pushNamed(context, '/17_history_log_screen'); }),
              ListTile(leading: const Icon(Icons.layers), title: const Text('Notifications'), onTap: () { Navigator.pop(context); Navigator.pushNamed(context, '/18_notifications_screen'); }),
              ListTile(leading: const Icon(Icons.layers), title: const Text('My Profile'), onTap: () { Navigator.pop(context); Navigator.pushNamed(context, '/19_profile_screen'); }),
              ListTile(leading: const Icon(Icons.layers), title: const Text('Edit Profile'), onTap: () { Navigator.pop(context); Navigator.pushNamed(context, '/20_edit_profile_screen'); }),
              ListTile(leading: const Icon(Icons.layers), title: const Text('Security & PIN'), onTap: () { Navigator.pop(context); Navigator.pushNamed(context, '/21_security_2fa_screen'); }),
              ListTile(leading: const Icon(Icons.layers), title: const Text('App Settings'), onTap: () { Navigator.pop(context); Navigator.pushNamed(context, '/22_settings_screen'); }),
              ListTile(leading: const Icon(Icons.layers), title: const Text('Help & FAQ'), onTap: () { Navigator.pop(context); Navigator.pushNamed(context, '/23_help_faq_screen'); }),
              ListTile(leading: const Icon(Icons.layers), title: const Text('About CaptchaPro'), onTap: () { Navigator.pop(context); Navigator.pushNamed(context, '/24_about_app_screen'); }),
          ],
        ),
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 260),
        child: _pages[_idx],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _idx,
        onDestinationSelected: (i) => setState(() => _idx = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.verified_user_outlined), label: 'Captcha'),
          NavigationDestination(icon: Icon(Icons.flash_on_outlined), label: 'Speed'),
          NavigationDestination(icon: Icon(Icons.leaderboard_outlined), label: 'Ranks'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}
