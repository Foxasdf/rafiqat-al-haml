import '../models/user_profile.dart';

/// Pure-Dart gentle, non-intrusive donation reminder policy.
/// Never interrupts first launch, onboarding, or active workouts.
class DonationReminderService {
  const DonationReminderService._();

  static const int minCompletedWorkouts = 3;
  static const int cooldownDays = 30;

  static bool shouldShowReminder({
    required UserProfileData profile,
    required int completedWorkouts,
    required DateTime now,
  }) {
    if (!profile.onboardingCompleted) return false;
    if (profile.donationOptOut) return false;
    if (completedWorkouts < minCompletedWorkouts) return false;
    final last = profile.lastDonationPromptAt;
    if (last != null && now.difference(last).inDays < cooldownDays) {
      return false;
    }
    return true;
  }
}
