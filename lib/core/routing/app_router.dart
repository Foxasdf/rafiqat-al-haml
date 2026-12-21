import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app_providers.dart';
import '../../domain/models/workout_plan.dart';
import '../../features/about/about_screen.dart';
import '../../features/exercise_library/exercise_library_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/kegel_trainer/kegel_trainer_screen.dart';
import '../../features/onboarding/language_picker_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/progress/progress_screen.dart';
import '../../features/safety_guide/safety_guide_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/support/support_screen.dart';
import '../../features/workout_player/workout_player_screen.dart';
import '../../features/workout_preview/workout_preview_screen.dart';
import '../../l10n/app_localizations.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final profileAsync = ref.watch(userProfileProvider);

  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      if (profileAsync.isLoading) return null;
      final profile = profileAsync.valueOrNull;
      final loc = state.matchedLocation;
      final isLanguage = loc == '/language';
      final isOnboarding = loc == '/onboarding';

      // Step 1: First startup — ask language before anything else.
      if (profile == null || profile.languageCode == null) {
        return isLanguage ? null : '/language';
      }

      // Step 2: Complete onboarding after language is chosen.
      if (!profile.onboardingCompleted) {
        if (isOnboarding || isLanguage) return null;
        return '/onboarding';
      }

      // Step 3: Already onboarded — return home if still on onboarding.
      if (isOnboarding) return '/';
      return null;
    },
    routes: [
      GoRoute(
        path: '/language',
        builder: (_, __) => const LanguagePickerScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (_, __) => const OnboardingScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => _MainNavShell(shell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(path: '/', builder: (_, __) => const HomeScreen()),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/library',
                builder: (_, __) => const ExerciseLibraryScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/progress',
                builder: (_, __) => const ProgressScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/settings',
                builder: (_, __) => const SettingsScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/workout-preview',
        builder: (context, state) {
          final session = state.extra as WorkoutSessionPlan;
          return WorkoutPreviewScreen(initialSession: session);
        },
      ),
      GoRoute(
        path: '/workout-player',
        builder: (context, state) {
          final session = state.extra as WorkoutSessionPlan;
          return WorkoutPlayerScreen(session: session);
        },
      ),
      GoRoute(
        path: '/kegel',
        builder: (_, __) => const KegelTrainerScreen(),
      ),
      GoRoute(
        path: '/safety-guide',
        builder: (_, __) => const SafetyGuideScreen(),
      ),
      GoRoute(
        path: '/support',
        builder: (_, __) => const SupportScreen(),
      ),
      GoRoute(
        path: '/about',
        builder: (_, __) => const AboutScreen(),
      ),
    ],
  );
});

class _MainNavShell extends StatelessWidget {
  const _MainNavShell({required this.shell});
  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: shell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        onDestinationSelected: (idx) =>
            shell.goBranch(idx, initialLocation: idx == shell.currentIndex),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home_rounded),
            label: l10n.navToday,
          ),
          NavigationDestination(
            icon: const Icon(Icons.grid_view_outlined),
            selectedIcon: const Icon(Icons.grid_view_rounded),
            label: l10n.navLibrary,
          ),
          NavigationDestination(
            icon: const Icon(Icons.insights_outlined),
            selectedIcon: const Icon(Icons.insights_rounded),
            label: l10n.navProgress,
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline_rounded),
            selectedIcon: const Icon(Icons.person_rounded),
            label: l10n.navProfile,
          ),
        ],
      ),
    );
  }
}
