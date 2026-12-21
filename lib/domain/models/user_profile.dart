import 'pregnancy_enums.dart';

class UserProfileData {
  const UserProfileData({
    required this.isPregnant,
    this.estimatedDueDate,
    required this.stageStartDate,
    required this.goals,
    required this.fitnessLevel,
    required this.initialEnergy,
    required this.painAreas,
    required this.equipment,
    required this.disclaimerAccepted,
    this.disclaimerAcceptedAt,
    required this.gaqpFlagged,
    required this.doctorClearedConfirmed,
    required this.onboardingCompleted,
    this.audioEnabled = true,
    this.hapticsEnabled = true,
    this.remindersEnabled = false,
    this.reminderHour = 10,
    this.reminderMinute = 0,
    this.themeMode = 'system',
    this.weeklyTargetDays = 4,
    this.languageCode,
    this.lastDonationPromptAt,
    this.donationPromptCount = 0,
    this.donationOptOut = false,
  });

  final bool isPregnant;
  final DateTime? estimatedDueDate;
  final DateTime stageStartDate;
  final Set<WorkoutGoal> goals;
  final FitnessLevel fitnessLevel;
  final EnergyLevel initialEnergy;
  final Set<PainArea> painAreas;
  final Set<EquipmentItem> equipment;
  final bool disclaimerAccepted;
  final DateTime? disclaimerAcceptedAt;
  final bool gaqpFlagged;
  final bool doctorClearedConfirmed;
  final bool onboardingCompleted;
  final bool audioEnabled;
  final bool hapticsEnabled;
  final bool remindersEnabled;
  final int reminderHour;
  final int reminderMinute;
  final String themeMode; // 'light' | 'dark' | 'system'
  final int weeklyTargetDays;
  final String? languageCode; // 'ar' | 'en' | null (not chosen yet)
  final DateTime? lastDonationPromptAt;
  final int donationPromptCount;
  final bool donationOptOut;

  bool get restrictedToGentleOnly => gaqpFlagged && !doctorClearedConfirmed;
  bool get isEnglish => languageCode == 'en';

  UserProfileData copyWith({
    bool? isPregnant,
    DateTime? estimatedDueDate,
    bool clearDueDate = false,
    DateTime? stageStartDate,
    Set<WorkoutGoal>? goals,
    FitnessLevel? fitnessLevel,
    EnergyLevel? initialEnergy,
    Set<PainArea>? painAreas,
    Set<EquipmentItem>? equipment,
    bool? disclaimerAccepted,
    DateTime? disclaimerAcceptedAt,
    bool? gaqpFlagged,
    bool? doctorClearedConfirmed,
    bool? onboardingCompleted,
    bool? audioEnabled,
    bool? hapticsEnabled,
    bool? remindersEnabled,
    int? reminderHour,
    int? reminderMinute,
    String? themeMode,
    int? weeklyTargetDays,
    String? languageCode,
    bool clearLanguageCode = false,
    DateTime? lastDonationPromptAt,
    int? donationPromptCount,
    bool? donationOptOut,
  }) {
    return UserProfileData(
      isPregnant: isPregnant ?? this.isPregnant,
      estimatedDueDate: clearDueDate
          ? null
          : (estimatedDueDate ?? this.estimatedDueDate),
      stageStartDate: stageStartDate ?? this.stageStartDate,
      goals: goals ?? this.goals,
      fitnessLevel: fitnessLevel ?? this.fitnessLevel,
      initialEnergy: initialEnergy ?? this.initialEnergy,
      painAreas: painAreas ?? this.painAreas,
      equipment: equipment ?? this.equipment,
      disclaimerAccepted: disclaimerAccepted ?? this.disclaimerAccepted,
      disclaimerAcceptedAt: disclaimerAcceptedAt ?? this.disclaimerAcceptedAt,
      gaqpFlagged: gaqpFlagged ?? this.gaqpFlagged,
      doctorClearedConfirmed:
          doctorClearedConfirmed ?? this.doctorClearedConfirmed,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      audioEnabled: audioEnabled ?? this.audioEnabled,
      hapticsEnabled: hapticsEnabled ?? this.hapticsEnabled,
      remindersEnabled: remindersEnabled ?? this.remindersEnabled,
      reminderHour: reminderHour ?? this.reminderHour,
      reminderMinute: reminderMinute ?? this.reminderMinute,
      themeMode: themeMode ?? this.themeMode,
      weeklyTargetDays: weeklyTargetDays ?? this.weeklyTargetDays,
      languageCode: clearLanguageCode
          ? null
          : (languageCode ?? this.languageCode),
      lastDonationPromptAt: lastDonationPromptAt ?? this.lastDonationPromptAt,
      donationPromptCount: donationPromptCount ?? this.donationPromptCount,
      donationOptOut: donationOptOut ?? this.donationOptOut,
    );
  }
}

class DailyCheckInData {
  const DailyCheckInData({
    required this.date,
    required this.energyLevel,
    required this.discomfortAreas,
    this.mood,
  });

  final DateTime date;
  final EnergyLevel energyLevel;
  final Set<PainArea> discomfortAreas;
  final String? mood;
}
