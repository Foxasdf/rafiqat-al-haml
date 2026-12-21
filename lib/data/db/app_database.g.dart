// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $UserProfilesTable extends UserProfiles
    with TableInfo<$UserProfilesTable, UserProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _isPregnantMeta = const VerificationMeta(
    'isPregnant',
  );
  @override
  late final GeneratedColumn<bool> isPregnant = GeneratedColumn<bool>(
    'is_pregnant',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_pregnant" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _estimatedDueDateMeta = const VerificationMeta(
    'estimatedDueDate',
  );
  @override
  late final GeneratedColumn<DateTime> estimatedDueDate =
      GeneratedColumn<DateTime>(
        'estimated_due_date',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _stageStartDateMeta = const VerificationMeta(
    'stageStartDate',
  );
  @override
  late final GeneratedColumn<DateTime> stageStartDate =
      GeneratedColumn<DateTime>(
        'stage_start_date',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _goalsJsonMeta = const VerificationMeta(
    'goalsJson',
  );
  @override
  late final GeneratedColumn<String> goalsJson = GeneratedColumn<String>(
    'goals_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _fitnessLevelMeta = const VerificationMeta(
    'fitnessLevel',
  );
  @override
  late final GeneratedColumn<String> fitnessLevel = GeneratedColumn<String>(
    'fitness_level',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('beginner'),
  );
  static const VerificationMeta _initialEnergyMeta = const VerificationMeta(
    'initialEnergy',
  );
  @override
  late final GeneratedColumn<String> initialEnergy = GeneratedColumn<String>(
    'initial_energy',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('moderate'),
  );
  static const VerificationMeta _painAreasJsonMeta = const VerificationMeta(
    'painAreasJson',
  );
  @override
  late final GeneratedColumn<String> painAreasJson = GeneratedColumn<String>(
    'pain_areas_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _equipmentJsonMeta = const VerificationMeta(
    'equipmentJson',
  );
  @override
  late final GeneratedColumn<String> equipmentJson = GeneratedColumn<String>(
    'equipment_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _disclaimerAcceptedMeta =
      const VerificationMeta('disclaimerAccepted');
  @override
  late final GeneratedColumn<bool> disclaimerAccepted = GeneratedColumn<bool>(
    'disclaimer_accepted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("disclaimer_accepted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _disclaimerAcceptedAtMeta =
      const VerificationMeta('disclaimerAcceptedAt');
  @override
  late final GeneratedColumn<DateTime> disclaimerAcceptedAt =
      GeneratedColumn<DateTime>(
        'disclaimer_accepted_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _gaqpFlaggedMeta = const VerificationMeta(
    'gaqpFlagged',
  );
  @override
  late final GeneratedColumn<bool> gaqpFlagged = GeneratedColumn<bool>(
    'gaqp_flagged',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("gaqp_flagged" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _doctorClearedConfirmedMeta =
      const VerificationMeta('doctorClearedConfirmed');
  @override
  late final GeneratedColumn<bool> doctorClearedConfirmed =
      GeneratedColumn<bool>(
        'doctor_cleared_confirmed',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("doctor_cleared_confirmed" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _onboardingCompletedMeta =
      const VerificationMeta('onboardingCompleted');
  @override
  late final GeneratedColumn<bool> onboardingCompleted = GeneratedColumn<bool>(
    'onboarding_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("onboarding_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _audioEnabledMeta = const VerificationMeta(
    'audioEnabled',
  );
  @override
  late final GeneratedColumn<bool> audioEnabled = GeneratedColumn<bool>(
    'audio_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("audio_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _hapticsEnabledMeta = const VerificationMeta(
    'hapticsEnabled',
  );
  @override
  late final GeneratedColumn<bool> hapticsEnabled = GeneratedColumn<bool>(
    'haptics_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("haptics_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _remindersEnabledMeta = const VerificationMeta(
    'remindersEnabled',
  );
  @override
  late final GeneratedColumn<bool> remindersEnabled = GeneratedColumn<bool>(
    'reminders_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("reminders_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _reminderHourMeta = const VerificationMeta(
    'reminderHour',
  );
  @override
  late final GeneratedColumn<int> reminderHour = GeneratedColumn<int>(
    'reminder_hour',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(10),
  );
  static const VerificationMeta _reminderMinuteMeta = const VerificationMeta(
    'reminderMinute',
  );
  @override
  late final GeneratedColumn<int> reminderMinute = GeneratedColumn<int>(
    'reminder_minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _themeModeMeta = const VerificationMeta(
    'themeMode',
  );
  @override
  late final GeneratedColumn<String> themeMode = GeneratedColumn<String>(
    'theme_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('system'),
  );
  static const VerificationMeta _weeklyTargetDaysMeta = const VerificationMeta(
    'weeklyTargetDays',
  );
  @override
  late final GeneratedColumn<int> weeklyTargetDays = GeneratedColumn<int>(
    'weekly_target_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(4),
  );
  static const VerificationMeta _languageCodeMeta = const VerificationMeta(
    'languageCode',
  );
  @override
  late final GeneratedColumn<String> languageCode = GeneratedColumn<String>(
    'language_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastDonationPromptAtMeta =
      const VerificationMeta('lastDonationPromptAt');
  @override
  late final GeneratedColumn<DateTime> lastDonationPromptAt =
      GeneratedColumn<DateTime>(
        'last_donation_prompt_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _donationPromptCountMeta =
      const VerificationMeta('donationPromptCount');
  @override
  late final GeneratedColumn<int> donationPromptCount = GeneratedColumn<int>(
    'donation_prompt_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _donationOptOutMeta = const VerificationMeta(
    'donationOptOut',
  );
  @override
  late final GeneratedColumn<bool> donationOptOut = GeneratedColumn<bool>(
    'donation_opt_out',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("donation_opt_out" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    isPregnant,
    estimatedDueDate,
    stageStartDate,
    goalsJson,
    fitnessLevel,
    initialEnergy,
    painAreasJson,
    equipmentJson,
    disclaimerAccepted,
    disclaimerAcceptedAt,
    gaqpFlagged,
    doctorClearedConfirmed,
    onboardingCompleted,
    audioEnabled,
    hapticsEnabled,
    remindersEnabled,
    reminderHour,
    reminderMinute,
    themeMode,
    weeklyTargetDays,
    languageCode,
    lastDonationPromptAt,
    donationPromptCount,
    donationOptOut,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserProfile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('is_pregnant')) {
      context.handle(
        _isPregnantMeta,
        isPregnant.isAcceptableOrUnknown(data['is_pregnant']!, _isPregnantMeta),
      );
    }
    if (data.containsKey('estimated_due_date')) {
      context.handle(
        _estimatedDueDateMeta,
        estimatedDueDate.isAcceptableOrUnknown(
          data['estimated_due_date']!,
          _estimatedDueDateMeta,
        ),
      );
    }
    if (data.containsKey('stage_start_date')) {
      context.handle(
        _stageStartDateMeta,
        stageStartDate.isAcceptableOrUnknown(
          data['stage_start_date']!,
          _stageStartDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_stageStartDateMeta);
    }
    if (data.containsKey('goals_json')) {
      context.handle(
        _goalsJsonMeta,
        goalsJson.isAcceptableOrUnknown(data['goals_json']!, _goalsJsonMeta),
      );
    }
    if (data.containsKey('fitness_level')) {
      context.handle(
        _fitnessLevelMeta,
        fitnessLevel.isAcceptableOrUnknown(
          data['fitness_level']!,
          _fitnessLevelMeta,
        ),
      );
    }
    if (data.containsKey('initial_energy')) {
      context.handle(
        _initialEnergyMeta,
        initialEnergy.isAcceptableOrUnknown(
          data['initial_energy']!,
          _initialEnergyMeta,
        ),
      );
    }
    if (data.containsKey('pain_areas_json')) {
      context.handle(
        _painAreasJsonMeta,
        painAreasJson.isAcceptableOrUnknown(
          data['pain_areas_json']!,
          _painAreasJsonMeta,
        ),
      );
    }
    if (data.containsKey('equipment_json')) {
      context.handle(
        _equipmentJsonMeta,
        equipmentJson.isAcceptableOrUnknown(
          data['equipment_json']!,
          _equipmentJsonMeta,
        ),
      );
    }
    if (data.containsKey('disclaimer_accepted')) {
      context.handle(
        _disclaimerAcceptedMeta,
        disclaimerAccepted.isAcceptableOrUnknown(
          data['disclaimer_accepted']!,
          _disclaimerAcceptedMeta,
        ),
      );
    }
    if (data.containsKey('disclaimer_accepted_at')) {
      context.handle(
        _disclaimerAcceptedAtMeta,
        disclaimerAcceptedAt.isAcceptableOrUnknown(
          data['disclaimer_accepted_at']!,
          _disclaimerAcceptedAtMeta,
        ),
      );
    }
    if (data.containsKey('gaqp_flagged')) {
      context.handle(
        _gaqpFlaggedMeta,
        gaqpFlagged.isAcceptableOrUnknown(
          data['gaqp_flagged']!,
          _gaqpFlaggedMeta,
        ),
      );
    }
    if (data.containsKey('doctor_cleared_confirmed')) {
      context.handle(
        _doctorClearedConfirmedMeta,
        doctorClearedConfirmed.isAcceptableOrUnknown(
          data['doctor_cleared_confirmed']!,
          _doctorClearedConfirmedMeta,
        ),
      );
    }
    if (data.containsKey('onboarding_completed')) {
      context.handle(
        _onboardingCompletedMeta,
        onboardingCompleted.isAcceptableOrUnknown(
          data['onboarding_completed']!,
          _onboardingCompletedMeta,
        ),
      );
    }
    if (data.containsKey('audio_enabled')) {
      context.handle(
        _audioEnabledMeta,
        audioEnabled.isAcceptableOrUnknown(
          data['audio_enabled']!,
          _audioEnabledMeta,
        ),
      );
    }
    if (data.containsKey('haptics_enabled')) {
      context.handle(
        _hapticsEnabledMeta,
        hapticsEnabled.isAcceptableOrUnknown(
          data['haptics_enabled']!,
          _hapticsEnabledMeta,
        ),
      );
    }
    if (data.containsKey('reminders_enabled')) {
      context.handle(
        _remindersEnabledMeta,
        remindersEnabled.isAcceptableOrUnknown(
          data['reminders_enabled']!,
          _remindersEnabledMeta,
        ),
      );
    }
    if (data.containsKey('reminder_hour')) {
      context.handle(
        _reminderHourMeta,
        reminderHour.isAcceptableOrUnknown(
          data['reminder_hour']!,
          _reminderHourMeta,
        ),
      );
    }
    if (data.containsKey('reminder_minute')) {
      context.handle(
        _reminderMinuteMeta,
        reminderMinute.isAcceptableOrUnknown(
          data['reminder_minute']!,
          _reminderMinuteMeta,
        ),
      );
    }
    if (data.containsKey('theme_mode')) {
      context.handle(
        _themeModeMeta,
        themeMode.isAcceptableOrUnknown(data['theme_mode']!, _themeModeMeta),
      );
    }
    if (data.containsKey('weekly_target_days')) {
      context.handle(
        _weeklyTargetDaysMeta,
        weeklyTargetDays.isAcceptableOrUnknown(
          data['weekly_target_days']!,
          _weeklyTargetDaysMeta,
        ),
      );
    }
    if (data.containsKey('language_code')) {
      context.handle(
        _languageCodeMeta,
        languageCode.isAcceptableOrUnknown(
          data['language_code']!,
          _languageCodeMeta,
        ),
      );
    }
    if (data.containsKey('last_donation_prompt_at')) {
      context.handle(
        _lastDonationPromptAtMeta,
        lastDonationPromptAt.isAcceptableOrUnknown(
          data['last_donation_prompt_at']!,
          _lastDonationPromptAtMeta,
        ),
      );
    }
    if (data.containsKey('donation_prompt_count')) {
      context.handle(
        _donationPromptCountMeta,
        donationPromptCount.isAcceptableOrUnknown(
          data['donation_prompt_count']!,
          _donationPromptCountMeta,
        ),
      );
    }
    if (data.containsKey('donation_opt_out')) {
      context.handle(
        _donationOptOutMeta,
        donationOptOut.isAcceptableOrUnknown(
          data['donation_opt_out']!,
          _donationOptOutMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserProfile(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      isPregnant: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_pregnant'],
      )!,
      estimatedDueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}estimated_due_date'],
      ),
      stageStartDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}stage_start_date'],
      )!,
      goalsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}goals_json'],
      )!,
      fitnessLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fitness_level'],
      )!,
      initialEnergy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}initial_energy'],
      )!,
      painAreasJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pain_areas_json'],
      )!,
      equipmentJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}equipment_json'],
      )!,
      disclaimerAccepted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}disclaimer_accepted'],
      )!,
      disclaimerAcceptedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}disclaimer_accepted_at'],
      ),
      gaqpFlagged: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}gaqp_flagged'],
      )!,
      doctorClearedConfirmed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}doctor_cleared_confirmed'],
      )!,
      onboardingCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}onboarding_completed'],
      )!,
      audioEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}audio_enabled'],
      )!,
      hapticsEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}haptics_enabled'],
      )!,
      remindersEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}reminders_enabled'],
      )!,
      reminderHour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_hour'],
      )!,
      reminderMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_minute'],
      )!,
      themeMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_mode'],
      )!,
      weeklyTargetDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekly_target_days'],
      )!,
      languageCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language_code'],
      ),
      lastDonationPromptAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_donation_prompt_at'],
      ),
      donationPromptCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}donation_prompt_count'],
      )!,
      donationOptOut: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}donation_opt_out'],
      )!,
    );
  }

  @override
  $UserProfilesTable createAlias(String alias) {
    return $UserProfilesTable(attachedDatabase, alias);
  }
}

class UserProfile extends DataClass implements Insertable<UserProfile> {
  final int id;
  final bool isPregnant;
  final DateTime? estimatedDueDate;
  final DateTime stageStartDate;
  final String goalsJson;
  final String fitnessLevel;
  final String initialEnergy;
  final String painAreasJson;
  final String equipmentJson;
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
  final String themeMode;
  final int weeklyTargetDays;
  final String? languageCode;
  final DateTime? lastDonationPromptAt;
  final int donationPromptCount;
  final bool donationOptOut;
  const UserProfile({
    required this.id,
    required this.isPregnant,
    this.estimatedDueDate,
    required this.stageStartDate,
    required this.goalsJson,
    required this.fitnessLevel,
    required this.initialEnergy,
    required this.painAreasJson,
    required this.equipmentJson,
    required this.disclaimerAccepted,
    this.disclaimerAcceptedAt,
    required this.gaqpFlagged,
    required this.doctorClearedConfirmed,
    required this.onboardingCompleted,
    required this.audioEnabled,
    required this.hapticsEnabled,
    required this.remindersEnabled,
    required this.reminderHour,
    required this.reminderMinute,
    required this.themeMode,
    required this.weeklyTargetDays,
    this.languageCode,
    this.lastDonationPromptAt,
    required this.donationPromptCount,
    required this.donationOptOut,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['is_pregnant'] = Variable<bool>(isPregnant);
    if (!nullToAbsent || estimatedDueDate != null) {
      map['estimated_due_date'] = Variable<DateTime>(estimatedDueDate);
    }
    map['stage_start_date'] = Variable<DateTime>(stageStartDate);
    map['goals_json'] = Variable<String>(goalsJson);
    map['fitness_level'] = Variable<String>(fitnessLevel);
    map['initial_energy'] = Variable<String>(initialEnergy);
    map['pain_areas_json'] = Variable<String>(painAreasJson);
    map['equipment_json'] = Variable<String>(equipmentJson);
    map['disclaimer_accepted'] = Variable<bool>(disclaimerAccepted);
    if (!nullToAbsent || disclaimerAcceptedAt != null) {
      map['disclaimer_accepted_at'] = Variable<DateTime>(disclaimerAcceptedAt);
    }
    map['gaqp_flagged'] = Variable<bool>(gaqpFlagged);
    map['doctor_cleared_confirmed'] = Variable<bool>(doctorClearedConfirmed);
    map['onboarding_completed'] = Variable<bool>(onboardingCompleted);
    map['audio_enabled'] = Variable<bool>(audioEnabled);
    map['haptics_enabled'] = Variable<bool>(hapticsEnabled);
    map['reminders_enabled'] = Variable<bool>(remindersEnabled);
    map['reminder_hour'] = Variable<int>(reminderHour);
    map['reminder_minute'] = Variable<int>(reminderMinute);
    map['theme_mode'] = Variable<String>(themeMode);
    map['weekly_target_days'] = Variable<int>(weeklyTargetDays);
    if (!nullToAbsent || languageCode != null) {
      map['language_code'] = Variable<String>(languageCode);
    }
    if (!nullToAbsent || lastDonationPromptAt != null) {
      map['last_donation_prompt_at'] = Variable<DateTime>(lastDonationPromptAt);
    }
    map['donation_prompt_count'] = Variable<int>(donationPromptCount);
    map['donation_opt_out'] = Variable<bool>(donationOptOut);
    return map;
  }

  UserProfilesCompanion toCompanion(bool nullToAbsent) {
    return UserProfilesCompanion(
      id: Value(id),
      isPregnant: Value(isPregnant),
      estimatedDueDate: estimatedDueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(estimatedDueDate),
      stageStartDate: Value(stageStartDate),
      goalsJson: Value(goalsJson),
      fitnessLevel: Value(fitnessLevel),
      initialEnergy: Value(initialEnergy),
      painAreasJson: Value(painAreasJson),
      equipmentJson: Value(equipmentJson),
      disclaimerAccepted: Value(disclaimerAccepted),
      disclaimerAcceptedAt: disclaimerAcceptedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(disclaimerAcceptedAt),
      gaqpFlagged: Value(gaqpFlagged),
      doctorClearedConfirmed: Value(doctorClearedConfirmed),
      onboardingCompleted: Value(onboardingCompleted),
      audioEnabled: Value(audioEnabled),
      hapticsEnabled: Value(hapticsEnabled),
      remindersEnabled: Value(remindersEnabled),
      reminderHour: Value(reminderHour),
      reminderMinute: Value(reminderMinute),
      themeMode: Value(themeMode),
      weeklyTargetDays: Value(weeklyTargetDays),
      languageCode: languageCode == null && nullToAbsent
          ? const Value.absent()
          : Value(languageCode),
      lastDonationPromptAt: lastDonationPromptAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastDonationPromptAt),
      donationPromptCount: Value(donationPromptCount),
      donationOptOut: Value(donationOptOut),
    );
  }

  factory UserProfile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserProfile(
      id: serializer.fromJson<int>(json['id']),
      isPregnant: serializer.fromJson<bool>(json['isPregnant']),
      estimatedDueDate: serializer.fromJson<DateTime?>(
        json['estimatedDueDate'],
      ),
      stageStartDate: serializer.fromJson<DateTime>(json['stageStartDate']),
      goalsJson: serializer.fromJson<String>(json['goalsJson']),
      fitnessLevel: serializer.fromJson<String>(json['fitnessLevel']),
      initialEnergy: serializer.fromJson<String>(json['initialEnergy']),
      painAreasJson: serializer.fromJson<String>(json['painAreasJson']),
      equipmentJson: serializer.fromJson<String>(json['equipmentJson']),
      disclaimerAccepted: serializer.fromJson<bool>(json['disclaimerAccepted']),
      disclaimerAcceptedAt: serializer.fromJson<DateTime?>(
        json['disclaimerAcceptedAt'],
      ),
      gaqpFlagged: serializer.fromJson<bool>(json['gaqpFlagged']),
      doctorClearedConfirmed: serializer.fromJson<bool>(
        json['doctorClearedConfirmed'],
      ),
      onboardingCompleted: serializer.fromJson<bool>(
        json['onboardingCompleted'],
      ),
      audioEnabled: serializer.fromJson<bool>(json['audioEnabled']),
      hapticsEnabled: serializer.fromJson<bool>(json['hapticsEnabled']),
      remindersEnabled: serializer.fromJson<bool>(json['remindersEnabled']),
      reminderHour: serializer.fromJson<int>(json['reminderHour']),
      reminderMinute: serializer.fromJson<int>(json['reminderMinute']),
      themeMode: serializer.fromJson<String>(json['themeMode']),
      weeklyTargetDays: serializer.fromJson<int>(json['weeklyTargetDays']),
      languageCode: serializer.fromJson<String?>(json['languageCode']),
      lastDonationPromptAt: serializer.fromJson<DateTime?>(
        json['lastDonationPromptAt'],
      ),
      donationPromptCount: serializer.fromJson<int>(
        json['donationPromptCount'],
      ),
      donationOptOut: serializer.fromJson<bool>(json['donationOptOut']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'isPregnant': serializer.toJson<bool>(isPregnant),
      'estimatedDueDate': serializer.toJson<DateTime?>(estimatedDueDate),
      'stageStartDate': serializer.toJson<DateTime>(stageStartDate),
      'goalsJson': serializer.toJson<String>(goalsJson),
      'fitnessLevel': serializer.toJson<String>(fitnessLevel),
      'initialEnergy': serializer.toJson<String>(initialEnergy),
      'painAreasJson': serializer.toJson<String>(painAreasJson),
      'equipmentJson': serializer.toJson<String>(equipmentJson),
      'disclaimerAccepted': serializer.toJson<bool>(disclaimerAccepted),
      'disclaimerAcceptedAt': serializer.toJson<DateTime?>(
        disclaimerAcceptedAt,
      ),
      'gaqpFlagged': serializer.toJson<bool>(gaqpFlagged),
      'doctorClearedConfirmed': serializer.toJson<bool>(doctorClearedConfirmed),
      'onboardingCompleted': serializer.toJson<bool>(onboardingCompleted),
      'audioEnabled': serializer.toJson<bool>(audioEnabled),
      'hapticsEnabled': serializer.toJson<bool>(hapticsEnabled),
      'remindersEnabled': serializer.toJson<bool>(remindersEnabled),
      'reminderHour': serializer.toJson<int>(reminderHour),
      'reminderMinute': serializer.toJson<int>(reminderMinute),
      'themeMode': serializer.toJson<String>(themeMode),
      'weeklyTargetDays': serializer.toJson<int>(weeklyTargetDays),
      'languageCode': serializer.toJson<String?>(languageCode),
      'lastDonationPromptAt': serializer.toJson<DateTime?>(
        lastDonationPromptAt,
      ),
      'donationPromptCount': serializer.toJson<int>(donationPromptCount),
      'donationOptOut': serializer.toJson<bool>(donationOptOut),
    };
  }

  UserProfile copyWith({
    int? id,
    bool? isPregnant,
    Value<DateTime?> estimatedDueDate = const Value.absent(),
    DateTime? stageStartDate,
    String? goalsJson,
    String? fitnessLevel,
    String? initialEnergy,
    String? painAreasJson,
    String? equipmentJson,
    bool? disclaimerAccepted,
    Value<DateTime?> disclaimerAcceptedAt = const Value.absent(),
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
    Value<String?> languageCode = const Value.absent(),
    Value<DateTime?> lastDonationPromptAt = const Value.absent(),
    int? donationPromptCount,
    bool? donationOptOut,
  }) => UserProfile(
    id: id ?? this.id,
    isPregnant: isPregnant ?? this.isPregnant,
    estimatedDueDate: estimatedDueDate.present
        ? estimatedDueDate.value
        : this.estimatedDueDate,
    stageStartDate: stageStartDate ?? this.stageStartDate,
    goalsJson: goalsJson ?? this.goalsJson,
    fitnessLevel: fitnessLevel ?? this.fitnessLevel,
    initialEnergy: initialEnergy ?? this.initialEnergy,
    painAreasJson: painAreasJson ?? this.painAreasJson,
    equipmentJson: equipmentJson ?? this.equipmentJson,
    disclaimerAccepted: disclaimerAccepted ?? this.disclaimerAccepted,
    disclaimerAcceptedAt: disclaimerAcceptedAt.present
        ? disclaimerAcceptedAt.value
        : this.disclaimerAcceptedAt,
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
    languageCode: languageCode.present ? languageCode.value : this.languageCode,
    lastDonationPromptAt: lastDonationPromptAt.present
        ? lastDonationPromptAt.value
        : this.lastDonationPromptAt,
    donationPromptCount: donationPromptCount ?? this.donationPromptCount,
    donationOptOut: donationOptOut ?? this.donationOptOut,
  );
  UserProfile copyWithCompanion(UserProfilesCompanion data) {
    return UserProfile(
      id: data.id.present ? data.id.value : this.id,
      isPregnant: data.isPregnant.present
          ? data.isPregnant.value
          : this.isPregnant,
      estimatedDueDate: data.estimatedDueDate.present
          ? data.estimatedDueDate.value
          : this.estimatedDueDate,
      stageStartDate: data.stageStartDate.present
          ? data.stageStartDate.value
          : this.stageStartDate,
      goalsJson: data.goalsJson.present ? data.goalsJson.value : this.goalsJson,
      fitnessLevel: data.fitnessLevel.present
          ? data.fitnessLevel.value
          : this.fitnessLevel,
      initialEnergy: data.initialEnergy.present
          ? data.initialEnergy.value
          : this.initialEnergy,
      painAreasJson: data.painAreasJson.present
          ? data.painAreasJson.value
          : this.painAreasJson,
      equipmentJson: data.equipmentJson.present
          ? data.equipmentJson.value
          : this.equipmentJson,
      disclaimerAccepted: data.disclaimerAccepted.present
          ? data.disclaimerAccepted.value
          : this.disclaimerAccepted,
      disclaimerAcceptedAt: data.disclaimerAcceptedAt.present
          ? data.disclaimerAcceptedAt.value
          : this.disclaimerAcceptedAt,
      gaqpFlagged: data.gaqpFlagged.present
          ? data.gaqpFlagged.value
          : this.gaqpFlagged,
      doctorClearedConfirmed: data.doctorClearedConfirmed.present
          ? data.doctorClearedConfirmed.value
          : this.doctorClearedConfirmed,
      onboardingCompleted: data.onboardingCompleted.present
          ? data.onboardingCompleted.value
          : this.onboardingCompleted,
      audioEnabled: data.audioEnabled.present
          ? data.audioEnabled.value
          : this.audioEnabled,
      hapticsEnabled: data.hapticsEnabled.present
          ? data.hapticsEnabled.value
          : this.hapticsEnabled,
      remindersEnabled: data.remindersEnabled.present
          ? data.remindersEnabled.value
          : this.remindersEnabled,
      reminderHour: data.reminderHour.present
          ? data.reminderHour.value
          : this.reminderHour,
      reminderMinute: data.reminderMinute.present
          ? data.reminderMinute.value
          : this.reminderMinute,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
      weeklyTargetDays: data.weeklyTargetDays.present
          ? data.weeklyTargetDays.value
          : this.weeklyTargetDays,
      languageCode: data.languageCode.present
          ? data.languageCode.value
          : this.languageCode,
      lastDonationPromptAt: data.lastDonationPromptAt.present
          ? data.lastDonationPromptAt.value
          : this.lastDonationPromptAt,
      donationPromptCount: data.donationPromptCount.present
          ? data.donationPromptCount.value
          : this.donationPromptCount,
      donationOptOut: data.donationOptOut.present
          ? data.donationOptOut.value
          : this.donationOptOut,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserProfile(')
          ..write('id: $id, ')
          ..write('isPregnant: $isPregnant, ')
          ..write('estimatedDueDate: $estimatedDueDate, ')
          ..write('stageStartDate: $stageStartDate, ')
          ..write('goalsJson: $goalsJson, ')
          ..write('fitnessLevel: $fitnessLevel, ')
          ..write('initialEnergy: $initialEnergy, ')
          ..write('painAreasJson: $painAreasJson, ')
          ..write('equipmentJson: $equipmentJson, ')
          ..write('disclaimerAccepted: $disclaimerAccepted, ')
          ..write('disclaimerAcceptedAt: $disclaimerAcceptedAt, ')
          ..write('gaqpFlagged: $gaqpFlagged, ')
          ..write('doctorClearedConfirmed: $doctorClearedConfirmed, ')
          ..write('onboardingCompleted: $onboardingCompleted, ')
          ..write('audioEnabled: $audioEnabled, ')
          ..write('hapticsEnabled: $hapticsEnabled, ')
          ..write('remindersEnabled: $remindersEnabled, ')
          ..write('reminderHour: $reminderHour, ')
          ..write('reminderMinute: $reminderMinute, ')
          ..write('themeMode: $themeMode, ')
          ..write('weeklyTargetDays: $weeklyTargetDays, ')
          ..write('languageCode: $languageCode, ')
          ..write('lastDonationPromptAt: $lastDonationPromptAt, ')
          ..write('donationPromptCount: $donationPromptCount, ')
          ..write('donationOptOut: $donationOptOut')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    isPregnant,
    estimatedDueDate,
    stageStartDate,
    goalsJson,
    fitnessLevel,
    initialEnergy,
    painAreasJson,
    equipmentJson,
    disclaimerAccepted,
    disclaimerAcceptedAt,
    gaqpFlagged,
    doctorClearedConfirmed,
    onboardingCompleted,
    audioEnabled,
    hapticsEnabled,
    remindersEnabled,
    reminderHour,
    reminderMinute,
    themeMode,
    weeklyTargetDays,
    languageCode,
    lastDonationPromptAt,
    donationPromptCount,
    donationOptOut,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserProfile &&
          other.id == this.id &&
          other.isPregnant == this.isPregnant &&
          other.estimatedDueDate == this.estimatedDueDate &&
          other.stageStartDate == this.stageStartDate &&
          other.goalsJson == this.goalsJson &&
          other.fitnessLevel == this.fitnessLevel &&
          other.initialEnergy == this.initialEnergy &&
          other.painAreasJson == this.painAreasJson &&
          other.equipmentJson == this.equipmentJson &&
          other.disclaimerAccepted == this.disclaimerAccepted &&
          other.disclaimerAcceptedAt == this.disclaimerAcceptedAt &&
          other.gaqpFlagged == this.gaqpFlagged &&
          other.doctorClearedConfirmed == this.doctorClearedConfirmed &&
          other.onboardingCompleted == this.onboardingCompleted &&
          other.audioEnabled == this.audioEnabled &&
          other.hapticsEnabled == this.hapticsEnabled &&
          other.remindersEnabled == this.remindersEnabled &&
          other.reminderHour == this.reminderHour &&
          other.reminderMinute == this.reminderMinute &&
          other.themeMode == this.themeMode &&
          other.weeklyTargetDays == this.weeklyTargetDays &&
          other.languageCode == this.languageCode &&
          other.lastDonationPromptAt == this.lastDonationPromptAt &&
          other.donationPromptCount == this.donationPromptCount &&
          other.donationOptOut == this.donationOptOut);
}

class UserProfilesCompanion extends UpdateCompanion<UserProfile> {
  final Value<int> id;
  final Value<bool> isPregnant;
  final Value<DateTime?> estimatedDueDate;
  final Value<DateTime> stageStartDate;
  final Value<String> goalsJson;
  final Value<String> fitnessLevel;
  final Value<String> initialEnergy;
  final Value<String> painAreasJson;
  final Value<String> equipmentJson;
  final Value<bool> disclaimerAccepted;
  final Value<DateTime?> disclaimerAcceptedAt;
  final Value<bool> gaqpFlagged;
  final Value<bool> doctorClearedConfirmed;
  final Value<bool> onboardingCompleted;
  final Value<bool> audioEnabled;
  final Value<bool> hapticsEnabled;
  final Value<bool> remindersEnabled;
  final Value<int> reminderHour;
  final Value<int> reminderMinute;
  final Value<String> themeMode;
  final Value<int> weeklyTargetDays;
  final Value<String?> languageCode;
  final Value<DateTime?> lastDonationPromptAt;
  final Value<int> donationPromptCount;
  final Value<bool> donationOptOut;
  const UserProfilesCompanion({
    this.id = const Value.absent(),
    this.isPregnant = const Value.absent(),
    this.estimatedDueDate = const Value.absent(),
    this.stageStartDate = const Value.absent(),
    this.goalsJson = const Value.absent(),
    this.fitnessLevel = const Value.absent(),
    this.initialEnergy = const Value.absent(),
    this.painAreasJson = const Value.absent(),
    this.equipmentJson = const Value.absent(),
    this.disclaimerAccepted = const Value.absent(),
    this.disclaimerAcceptedAt = const Value.absent(),
    this.gaqpFlagged = const Value.absent(),
    this.doctorClearedConfirmed = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
    this.audioEnabled = const Value.absent(),
    this.hapticsEnabled = const Value.absent(),
    this.remindersEnabled = const Value.absent(),
    this.reminderHour = const Value.absent(),
    this.reminderMinute = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.weeklyTargetDays = const Value.absent(),
    this.languageCode = const Value.absent(),
    this.lastDonationPromptAt = const Value.absent(),
    this.donationPromptCount = const Value.absent(),
    this.donationOptOut = const Value.absent(),
  });
  UserProfilesCompanion.insert({
    this.id = const Value.absent(),
    this.isPregnant = const Value.absent(),
    this.estimatedDueDate = const Value.absent(),
    required DateTime stageStartDate,
    this.goalsJson = const Value.absent(),
    this.fitnessLevel = const Value.absent(),
    this.initialEnergy = const Value.absent(),
    this.painAreasJson = const Value.absent(),
    this.equipmentJson = const Value.absent(),
    this.disclaimerAccepted = const Value.absent(),
    this.disclaimerAcceptedAt = const Value.absent(),
    this.gaqpFlagged = const Value.absent(),
    this.doctorClearedConfirmed = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
    this.audioEnabled = const Value.absent(),
    this.hapticsEnabled = const Value.absent(),
    this.remindersEnabled = const Value.absent(),
    this.reminderHour = const Value.absent(),
    this.reminderMinute = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.weeklyTargetDays = const Value.absent(),
    this.languageCode = const Value.absent(),
    this.lastDonationPromptAt = const Value.absent(),
    this.donationPromptCount = const Value.absent(),
    this.donationOptOut = const Value.absent(),
  }) : stageStartDate = Value(stageStartDate);
  static Insertable<UserProfile> custom({
    Expression<int>? id,
    Expression<bool>? isPregnant,
    Expression<DateTime>? estimatedDueDate,
    Expression<DateTime>? stageStartDate,
    Expression<String>? goalsJson,
    Expression<String>? fitnessLevel,
    Expression<String>? initialEnergy,
    Expression<String>? painAreasJson,
    Expression<String>? equipmentJson,
    Expression<bool>? disclaimerAccepted,
    Expression<DateTime>? disclaimerAcceptedAt,
    Expression<bool>? gaqpFlagged,
    Expression<bool>? doctorClearedConfirmed,
    Expression<bool>? onboardingCompleted,
    Expression<bool>? audioEnabled,
    Expression<bool>? hapticsEnabled,
    Expression<bool>? remindersEnabled,
    Expression<int>? reminderHour,
    Expression<int>? reminderMinute,
    Expression<String>? themeMode,
    Expression<int>? weeklyTargetDays,
    Expression<String>? languageCode,
    Expression<DateTime>? lastDonationPromptAt,
    Expression<int>? donationPromptCount,
    Expression<bool>? donationOptOut,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (isPregnant != null) 'is_pregnant': isPregnant,
      if (estimatedDueDate != null) 'estimated_due_date': estimatedDueDate,
      if (stageStartDate != null) 'stage_start_date': stageStartDate,
      if (goalsJson != null) 'goals_json': goalsJson,
      if (fitnessLevel != null) 'fitness_level': fitnessLevel,
      if (initialEnergy != null) 'initial_energy': initialEnergy,
      if (painAreasJson != null) 'pain_areas_json': painAreasJson,
      if (equipmentJson != null) 'equipment_json': equipmentJson,
      if (disclaimerAccepted != null) 'disclaimer_accepted': disclaimerAccepted,
      if (disclaimerAcceptedAt != null)
        'disclaimer_accepted_at': disclaimerAcceptedAt,
      if (gaqpFlagged != null) 'gaqp_flagged': gaqpFlagged,
      if (doctorClearedConfirmed != null)
        'doctor_cleared_confirmed': doctorClearedConfirmed,
      if (onboardingCompleted != null)
        'onboarding_completed': onboardingCompleted,
      if (audioEnabled != null) 'audio_enabled': audioEnabled,
      if (hapticsEnabled != null) 'haptics_enabled': hapticsEnabled,
      if (remindersEnabled != null) 'reminders_enabled': remindersEnabled,
      if (reminderHour != null) 'reminder_hour': reminderHour,
      if (reminderMinute != null) 'reminder_minute': reminderMinute,
      if (themeMode != null) 'theme_mode': themeMode,
      if (weeklyTargetDays != null) 'weekly_target_days': weeklyTargetDays,
      if (languageCode != null) 'language_code': languageCode,
      if (lastDonationPromptAt != null)
        'last_donation_prompt_at': lastDonationPromptAt,
      if (donationPromptCount != null)
        'donation_prompt_count': donationPromptCount,
      if (donationOptOut != null) 'donation_opt_out': donationOptOut,
    });
  }

  UserProfilesCompanion copyWith({
    Value<int>? id,
    Value<bool>? isPregnant,
    Value<DateTime?>? estimatedDueDate,
    Value<DateTime>? stageStartDate,
    Value<String>? goalsJson,
    Value<String>? fitnessLevel,
    Value<String>? initialEnergy,
    Value<String>? painAreasJson,
    Value<String>? equipmentJson,
    Value<bool>? disclaimerAccepted,
    Value<DateTime?>? disclaimerAcceptedAt,
    Value<bool>? gaqpFlagged,
    Value<bool>? doctorClearedConfirmed,
    Value<bool>? onboardingCompleted,
    Value<bool>? audioEnabled,
    Value<bool>? hapticsEnabled,
    Value<bool>? remindersEnabled,
    Value<int>? reminderHour,
    Value<int>? reminderMinute,
    Value<String>? themeMode,
    Value<int>? weeklyTargetDays,
    Value<String?>? languageCode,
    Value<DateTime?>? lastDonationPromptAt,
    Value<int>? donationPromptCount,
    Value<bool>? donationOptOut,
  }) {
    return UserProfilesCompanion(
      id: id ?? this.id,
      isPregnant: isPregnant ?? this.isPregnant,
      estimatedDueDate: estimatedDueDate ?? this.estimatedDueDate,
      stageStartDate: stageStartDate ?? this.stageStartDate,
      goalsJson: goalsJson ?? this.goalsJson,
      fitnessLevel: fitnessLevel ?? this.fitnessLevel,
      initialEnergy: initialEnergy ?? this.initialEnergy,
      painAreasJson: painAreasJson ?? this.painAreasJson,
      equipmentJson: equipmentJson ?? this.equipmentJson,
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
      languageCode: languageCode ?? this.languageCode,
      lastDonationPromptAt: lastDonationPromptAt ?? this.lastDonationPromptAt,
      donationPromptCount: donationPromptCount ?? this.donationPromptCount,
      donationOptOut: donationOptOut ?? this.donationOptOut,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (isPregnant.present) {
      map['is_pregnant'] = Variable<bool>(isPregnant.value);
    }
    if (estimatedDueDate.present) {
      map['estimated_due_date'] = Variable<DateTime>(estimatedDueDate.value);
    }
    if (stageStartDate.present) {
      map['stage_start_date'] = Variable<DateTime>(stageStartDate.value);
    }
    if (goalsJson.present) {
      map['goals_json'] = Variable<String>(goalsJson.value);
    }
    if (fitnessLevel.present) {
      map['fitness_level'] = Variable<String>(fitnessLevel.value);
    }
    if (initialEnergy.present) {
      map['initial_energy'] = Variable<String>(initialEnergy.value);
    }
    if (painAreasJson.present) {
      map['pain_areas_json'] = Variable<String>(painAreasJson.value);
    }
    if (equipmentJson.present) {
      map['equipment_json'] = Variable<String>(equipmentJson.value);
    }
    if (disclaimerAccepted.present) {
      map['disclaimer_accepted'] = Variable<bool>(disclaimerAccepted.value);
    }
    if (disclaimerAcceptedAt.present) {
      map['disclaimer_accepted_at'] = Variable<DateTime>(
        disclaimerAcceptedAt.value,
      );
    }
    if (gaqpFlagged.present) {
      map['gaqp_flagged'] = Variable<bool>(gaqpFlagged.value);
    }
    if (doctorClearedConfirmed.present) {
      map['doctor_cleared_confirmed'] = Variable<bool>(
        doctorClearedConfirmed.value,
      );
    }
    if (onboardingCompleted.present) {
      map['onboarding_completed'] = Variable<bool>(onboardingCompleted.value);
    }
    if (audioEnabled.present) {
      map['audio_enabled'] = Variable<bool>(audioEnabled.value);
    }
    if (hapticsEnabled.present) {
      map['haptics_enabled'] = Variable<bool>(hapticsEnabled.value);
    }
    if (remindersEnabled.present) {
      map['reminders_enabled'] = Variable<bool>(remindersEnabled.value);
    }
    if (reminderHour.present) {
      map['reminder_hour'] = Variable<int>(reminderHour.value);
    }
    if (reminderMinute.present) {
      map['reminder_minute'] = Variable<int>(reminderMinute.value);
    }
    if (themeMode.present) {
      map['theme_mode'] = Variable<String>(themeMode.value);
    }
    if (weeklyTargetDays.present) {
      map['weekly_target_days'] = Variable<int>(weeklyTargetDays.value);
    }
    if (languageCode.present) {
      map['language_code'] = Variable<String>(languageCode.value);
    }
    if (lastDonationPromptAt.present) {
      map['last_donation_prompt_at'] = Variable<DateTime>(
        lastDonationPromptAt.value,
      );
    }
    if (donationPromptCount.present) {
      map['donation_prompt_count'] = Variable<int>(donationPromptCount.value);
    }
    if (donationOptOut.present) {
      map['donation_opt_out'] = Variable<bool>(donationOptOut.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserProfilesCompanion(')
          ..write('id: $id, ')
          ..write('isPregnant: $isPregnant, ')
          ..write('estimatedDueDate: $estimatedDueDate, ')
          ..write('stageStartDate: $stageStartDate, ')
          ..write('goalsJson: $goalsJson, ')
          ..write('fitnessLevel: $fitnessLevel, ')
          ..write('initialEnergy: $initialEnergy, ')
          ..write('painAreasJson: $painAreasJson, ')
          ..write('equipmentJson: $equipmentJson, ')
          ..write('disclaimerAccepted: $disclaimerAccepted, ')
          ..write('disclaimerAcceptedAt: $disclaimerAcceptedAt, ')
          ..write('gaqpFlagged: $gaqpFlagged, ')
          ..write('doctorClearedConfirmed: $doctorClearedConfirmed, ')
          ..write('onboardingCompleted: $onboardingCompleted, ')
          ..write('audioEnabled: $audioEnabled, ')
          ..write('hapticsEnabled: $hapticsEnabled, ')
          ..write('remindersEnabled: $remindersEnabled, ')
          ..write('reminderHour: $reminderHour, ')
          ..write('reminderMinute: $reminderMinute, ')
          ..write('themeMode: $themeMode, ')
          ..write('weeklyTargetDays: $weeklyTargetDays, ')
          ..write('languageCode: $languageCode, ')
          ..write('lastDonationPromptAt: $lastDonationPromptAt, ')
          ..write('donationPromptCount: $donationPromptCount, ')
          ..write('donationOptOut: $donationOptOut')
          ..write(')'))
        .toString();
  }
}

class $DailyCheckInsTable extends DailyCheckIns
    with TableInfo<$DailyCheckInsTable, DailyCheckIn> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyCheckInsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _energyLevelMeta = const VerificationMeta(
    'energyLevel',
  );
  @override
  late final GeneratedColumn<String> energyLevel = GeneratedColumn<String>(
    'energy_level',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _discomfortAreasJsonMeta =
      const VerificationMeta('discomfortAreasJson');
  @override
  late final GeneratedColumn<String> discomfortAreasJson =
      GeneratedColumn<String>(
        'discomfort_areas_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _moodMeta = const VerificationMeta('mood');
  @override
  late final GeneratedColumn<String> mood = GeneratedColumn<String>(
    'mood',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    date,
    energyLevel,
    discomfortAreasJson,
    mood,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_check_ins';
  @override
  VerificationContext validateIntegrity(
    Insertable<DailyCheckIn> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('energy_level')) {
      context.handle(
        _energyLevelMeta,
        energyLevel.isAcceptableOrUnknown(
          data['energy_level']!,
          _energyLevelMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_energyLevelMeta);
    }
    if (data.containsKey('discomfort_areas_json')) {
      context.handle(
        _discomfortAreasJsonMeta,
        discomfortAreasJson.isAcceptableOrUnknown(
          data['discomfort_areas_json']!,
          _discomfortAreasJsonMeta,
        ),
      );
    }
    if (data.containsKey('mood')) {
      context.handle(
        _moodMeta,
        mood.isAcceptableOrUnknown(data['mood']!, _moodMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DailyCheckIn map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyCheckIn(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      energyLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}energy_level'],
      )!,
      discomfortAreasJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}discomfort_areas_json'],
      )!,
      mood: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mood'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $DailyCheckInsTable createAlias(String alias) {
    return $DailyCheckInsTable(attachedDatabase, alias);
  }
}

class DailyCheckIn extends DataClass implements Insertable<DailyCheckIn> {
  final int id;
  final DateTime date;
  final String energyLevel;
  final String discomfortAreasJson;
  final String? mood;
  final DateTime createdAt;
  const DailyCheckIn({
    required this.id,
    required this.date,
    required this.energyLevel,
    required this.discomfortAreasJson,
    this.mood,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date'] = Variable<DateTime>(date);
    map['energy_level'] = Variable<String>(energyLevel);
    map['discomfort_areas_json'] = Variable<String>(discomfortAreasJson);
    if (!nullToAbsent || mood != null) {
      map['mood'] = Variable<String>(mood);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  DailyCheckInsCompanion toCompanion(bool nullToAbsent) {
    return DailyCheckInsCompanion(
      id: Value(id),
      date: Value(date),
      energyLevel: Value(energyLevel),
      discomfortAreasJson: Value(discomfortAreasJson),
      mood: mood == null && nullToAbsent ? const Value.absent() : Value(mood),
      createdAt: Value(createdAt),
    );
  }

  factory DailyCheckIn.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyCheckIn(
      id: serializer.fromJson<int>(json['id']),
      date: serializer.fromJson<DateTime>(json['date']),
      energyLevel: serializer.fromJson<String>(json['energyLevel']),
      discomfortAreasJson: serializer.fromJson<String>(
        json['discomfortAreasJson'],
      ),
      mood: serializer.fromJson<String?>(json['mood']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'date': serializer.toJson<DateTime>(date),
      'energyLevel': serializer.toJson<String>(energyLevel),
      'discomfortAreasJson': serializer.toJson<String>(discomfortAreasJson),
      'mood': serializer.toJson<String?>(mood),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  DailyCheckIn copyWith({
    int? id,
    DateTime? date,
    String? energyLevel,
    String? discomfortAreasJson,
    Value<String?> mood = const Value.absent(),
    DateTime? createdAt,
  }) => DailyCheckIn(
    id: id ?? this.id,
    date: date ?? this.date,
    energyLevel: energyLevel ?? this.energyLevel,
    discomfortAreasJson: discomfortAreasJson ?? this.discomfortAreasJson,
    mood: mood.present ? mood.value : this.mood,
    createdAt: createdAt ?? this.createdAt,
  );
  DailyCheckIn copyWithCompanion(DailyCheckInsCompanion data) {
    return DailyCheckIn(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      energyLevel: data.energyLevel.present
          ? data.energyLevel.value
          : this.energyLevel,
      discomfortAreasJson: data.discomfortAreasJson.present
          ? data.discomfortAreasJson.value
          : this.discomfortAreasJson,
      mood: data.mood.present ? data.mood.value : this.mood,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyCheckIn(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('energyLevel: $energyLevel, ')
          ..write('discomfortAreasJson: $discomfortAreasJson, ')
          ..write('mood: $mood, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, date, energyLevel, discomfortAreasJson, mood, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyCheckIn &&
          other.id == this.id &&
          other.date == this.date &&
          other.energyLevel == this.energyLevel &&
          other.discomfortAreasJson == this.discomfortAreasJson &&
          other.mood == this.mood &&
          other.createdAt == this.createdAt);
}

class DailyCheckInsCompanion extends UpdateCompanion<DailyCheckIn> {
  final Value<int> id;
  final Value<DateTime> date;
  final Value<String> energyLevel;
  final Value<String> discomfortAreasJson;
  final Value<String?> mood;
  final Value<DateTime> createdAt;
  const DailyCheckInsCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.energyLevel = const Value.absent(),
    this.discomfortAreasJson = const Value.absent(),
    this.mood = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  DailyCheckInsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime date,
    required String energyLevel,
    this.discomfortAreasJson = const Value.absent(),
    this.mood = const Value.absent(),
    required DateTime createdAt,
  }) : date = Value(date),
       energyLevel = Value(energyLevel),
       createdAt = Value(createdAt);
  static Insertable<DailyCheckIn> custom({
    Expression<int>? id,
    Expression<DateTime>? date,
    Expression<String>? energyLevel,
    Expression<String>? discomfortAreasJson,
    Expression<String>? mood,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (energyLevel != null) 'energy_level': energyLevel,
      if (discomfortAreasJson != null)
        'discomfort_areas_json': discomfortAreasJson,
      if (mood != null) 'mood': mood,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  DailyCheckInsCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? date,
    Value<String>? energyLevel,
    Value<String>? discomfortAreasJson,
    Value<String?>? mood,
    Value<DateTime>? createdAt,
  }) {
    return DailyCheckInsCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      energyLevel: energyLevel ?? this.energyLevel,
      discomfortAreasJson: discomfortAreasJson ?? this.discomfortAreasJson,
      mood: mood ?? this.mood,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (energyLevel.present) {
      map['energy_level'] = Variable<String>(energyLevel.value);
    }
    if (discomfortAreasJson.present) {
      map['discomfort_areas_json'] = Variable<String>(
        discomfortAreasJson.value,
      );
    }
    if (mood.present) {
      map['mood'] = Variable<String>(mood.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyCheckInsCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('energyLevel: $energyLevel, ')
          ..write('discomfortAreasJson: $discomfortAreasJson, ')
          ..write('mood: $mood, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $WorkoutLogsTable extends WorkoutLogs
    with TableInfo<$WorkoutLogsTable, WorkoutLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkoutLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionTitleArMeta = const VerificationMeta(
    'sessionTitleAr',
  );
  @override
  late final GeneratedColumn<String> sessionTitleAr = GeneratedColumn<String>(
    'session_title_ar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionTypeMeta = const VerificationMeta(
    'sessionType',
  );
  @override
  late final GeneratedColumn<String> sessionType = GeneratedColumn<String>(
    'session_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pregnancyWeekMeta = const VerificationMeta(
    'pregnancyWeek',
  );
  @override
  late final GeneratedColumn<int> pregnancyWeek = GeneratedColumn<int>(
    'pregnancy_week',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationSecondsMeta = const VerificationMeta(
    'durationSeconds',
  );
  @override
  late final GeneratedColumn<int> durationSeconds = GeneratedColumn<int>(
    'duration_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exercisesCompletedMeta =
      const VerificationMeta('exercisesCompleted');
  @override
  late final GeneratedColumn<int> exercisesCompleted = GeneratedColumn<int>(
    'exercises_completed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exercisesSkippedMeta = const VerificationMeta(
    'exercisesSkipped',
  );
  @override
  late final GeneratedColumn<int> exercisesSkipped = GeneratedColumn<int>(
    'exercises_skipped',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rpeScoreMeta = const VerificationMeta(
    'rpeScore',
  );
  @override
  late final GeneratedColumn<int> rpeScore = GeneratedColumn<int>(
    'rpe_score',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reducedIntensityUsedMeta =
      const VerificationMeta('reducedIntensityUsed');
  @override
  late final GeneratedColumn<bool> reducedIntensityUsed = GeneratedColumn<bool>(
    'reduced_intensity_used',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("reduced_intensity_used" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _feelingAfterMeta = const VerificationMeta(
    'feelingAfter',
  );
  @override
  late final GeneratedColumn<String> feelingAfter = GeneratedColumn<String>(
    'feeling_after',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sessionId,
    sessionTitleAr,
    sessionType,
    pregnancyWeek,
    durationSeconds,
    exercisesCompleted,
    exercisesSkipped,
    rpeScore,
    reducedIntensityUsed,
    feelingAfter,
    completedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workout_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkoutLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('session_title_ar')) {
      context.handle(
        _sessionTitleArMeta,
        sessionTitleAr.isAcceptableOrUnknown(
          data['session_title_ar']!,
          _sessionTitleArMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sessionTitleArMeta);
    }
    if (data.containsKey('session_type')) {
      context.handle(
        _sessionTypeMeta,
        sessionType.isAcceptableOrUnknown(
          data['session_type']!,
          _sessionTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sessionTypeMeta);
    }
    if (data.containsKey('pregnancy_week')) {
      context.handle(
        _pregnancyWeekMeta,
        pregnancyWeek.isAcceptableOrUnknown(
          data['pregnancy_week']!,
          _pregnancyWeekMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_pregnancyWeekMeta);
    }
    if (data.containsKey('duration_seconds')) {
      context.handle(
        _durationSecondsMeta,
        durationSeconds.isAcceptableOrUnknown(
          data['duration_seconds']!,
          _durationSecondsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_durationSecondsMeta);
    }
    if (data.containsKey('exercises_completed')) {
      context.handle(
        _exercisesCompletedMeta,
        exercisesCompleted.isAcceptableOrUnknown(
          data['exercises_completed']!,
          _exercisesCompletedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_exercisesCompletedMeta);
    }
    if (data.containsKey('exercises_skipped')) {
      context.handle(
        _exercisesSkippedMeta,
        exercisesSkipped.isAcceptableOrUnknown(
          data['exercises_skipped']!,
          _exercisesSkippedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_exercisesSkippedMeta);
    }
    if (data.containsKey('rpe_score')) {
      context.handle(
        _rpeScoreMeta,
        rpeScore.isAcceptableOrUnknown(data['rpe_score']!, _rpeScoreMeta),
      );
    }
    if (data.containsKey('reduced_intensity_used')) {
      context.handle(
        _reducedIntensityUsedMeta,
        reducedIntensityUsed.isAcceptableOrUnknown(
          data['reduced_intensity_used']!,
          _reducedIntensityUsedMeta,
        ),
      );
    }
    if (data.containsKey('feeling_after')) {
      context.handle(
        _feelingAfterMeta,
        feelingAfter.isAcceptableOrUnknown(
          data['feeling_after']!,
          _feelingAfterMeta,
        ),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_completedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkoutLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      sessionTitleAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_title_ar'],
      )!,
      sessionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_type'],
      )!,
      pregnancyWeek: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pregnancy_week'],
      )!,
      durationSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_seconds'],
      )!,
      exercisesCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}exercises_completed'],
      )!,
      exercisesSkipped: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}exercises_skipped'],
      )!,
      rpeScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rpe_score'],
      ),
      reducedIntensityUsed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}reduced_intensity_used'],
      )!,
      feelingAfter: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}feeling_after'],
      ),
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      )!,
    );
  }

  @override
  $WorkoutLogsTable createAlias(String alias) {
    return $WorkoutLogsTable(attachedDatabase, alias);
  }
}

class WorkoutLog extends DataClass implements Insertable<WorkoutLog> {
  final int id;
  final String sessionId;
  final String sessionTitleAr;
  final String sessionType;
  final int pregnancyWeek;
  final int durationSeconds;
  final int exercisesCompleted;
  final int exercisesSkipped;
  final int? rpeScore;
  final bool reducedIntensityUsed;
  final String? feelingAfter;
  final DateTime completedAt;
  const WorkoutLog({
    required this.id,
    required this.sessionId,
    required this.sessionTitleAr,
    required this.sessionType,
    required this.pregnancyWeek,
    required this.durationSeconds,
    required this.exercisesCompleted,
    required this.exercisesSkipped,
    this.rpeScore,
    required this.reducedIntensityUsed,
    this.feelingAfter,
    required this.completedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['session_id'] = Variable<String>(sessionId);
    map['session_title_ar'] = Variable<String>(sessionTitleAr);
    map['session_type'] = Variable<String>(sessionType);
    map['pregnancy_week'] = Variable<int>(pregnancyWeek);
    map['duration_seconds'] = Variable<int>(durationSeconds);
    map['exercises_completed'] = Variable<int>(exercisesCompleted);
    map['exercises_skipped'] = Variable<int>(exercisesSkipped);
    if (!nullToAbsent || rpeScore != null) {
      map['rpe_score'] = Variable<int>(rpeScore);
    }
    map['reduced_intensity_used'] = Variable<bool>(reducedIntensityUsed);
    if (!nullToAbsent || feelingAfter != null) {
      map['feeling_after'] = Variable<String>(feelingAfter);
    }
    map['completed_at'] = Variable<DateTime>(completedAt);
    return map;
  }

  WorkoutLogsCompanion toCompanion(bool nullToAbsent) {
    return WorkoutLogsCompanion(
      id: Value(id),
      sessionId: Value(sessionId),
      sessionTitleAr: Value(sessionTitleAr),
      sessionType: Value(sessionType),
      pregnancyWeek: Value(pregnancyWeek),
      durationSeconds: Value(durationSeconds),
      exercisesCompleted: Value(exercisesCompleted),
      exercisesSkipped: Value(exercisesSkipped),
      rpeScore: rpeScore == null && nullToAbsent
          ? const Value.absent()
          : Value(rpeScore),
      reducedIntensityUsed: Value(reducedIntensityUsed),
      feelingAfter: feelingAfter == null && nullToAbsent
          ? const Value.absent()
          : Value(feelingAfter),
      completedAt: Value(completedAt),
    );
  }

  factory WorkoutLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutLog(
      id: serializer.fromJson<int>(json['id']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      sessionTitleAr: serializer.fromJson<String>(json['sessionTitleAr']),
      sessionType: serializer.fromJson<String>(json['sessionType']),
      pregnancyWeek: serializer.fromJson<int>(json['pregnancyWeek']),
      durationSeconds: serializer.fromJson<int>(json['durationSeconds']),
      exercisesCompleted: serializer.fromJson<int>(json['exercisesCompleted']),
      exercisesSkipped: serializer.fromJson<int>(json['exercisesSkipped']),
      rpeScore: serializer.fromJson<int?>(json['rpeScore']),
      reducedIntensityUsed: serializer.fromJson<bool>(
        json['reducedIntensityUsed'],
      ),
      feelingAfter: serializer.fromJson<String?>(json['feelingAfter']),
      completedAt: serializer.fromJson<DateTime>(json['completedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sessionId': serializer.toJson<String>(sessionId),
      'sessionTitleAr': serializer.toJson<String>(sessionTitleAr),
      'sessionType': serializer.toJson<String>(sessionType),
      'pregnancyWeek': serializer.toJson<int>(pregnancyWeek),
      'durationSeconds': serializer.toJson<int>(durationSeconds),
      'exercisesCompleted': serializer.toJson<int>(exercisesCompleted),
      'exercisesSkipped': serializer.toJson<int>(exercisesSkipped),
      'rpeScore': serializer.toJson<int?>(rpeScore),
      'reducedIntensityUsed': serializer.toJson<bool>(reducedIntensityUsed),
      'feelingAfter': serializer.toJson<String?>(feelingAfter),
      'completedAt': serializer.toJson<DateTime>(completedAt),
    };
  }

  WorkoutLog copyWith({
    int? id,
    String? sessionId,
    String? sessionTitleAr,
    String? sessionType,
    int? pregnancyWeek,
    int? durationSeconds,
    int? exercisesCompleted,
    int? exercisesSkipped,
    Value<int?> rpeScore = const Value.absent(),
    bool? reducedIntensityUsed,
    Value<String?> feelingAfter = const Value.absent(),
    DateTime? completedAt,
  }) => WorkoutLog(
    id: id ?? this.id,
    sessionId: sessionId ?? this.sessionId,
    sessionTitleAr: sessionTitleAr ?? this.sessionTitleAr,
    sessionType: sessionType ?? this.sessionType,
    pregnancyWeek: pregnancyWeek ?? this.pregnancyWeek,
    durationSeconds: durationSeconds ?? this.durationSeconds,
    exercisesCompleted: exercisesCompleted ?? this.exercisesCompleted,
    exercisesSkipped: exercisesSkipped ?? this.exercisesSkipped,
    rpeScore: rpeScore.present ? rpeScore.value : this.rpeScore,
    reducedIntensityUsed: reducedIntensityUsed ?? this.reducedIntensityUsed,
    feelingAfter: feelingAfter.present ? feelingAfter.value : this.feelingAfter,
    completedAt: completedAt ?? this.completedAt,
  );
  WorkoutLog copyWithCompanion(WorkoutLogsCompanion data) {
    return WorkoutLog(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      sessionTitleAr: data.sessionTitleAr.present
          ? data.sessionTitleAr.value
          : this.sessionTitleAr,
      sessionType: data.sessionType.present
          ? data.sessionType.value
          : this.sessionType,
      pregnancyWeek: data.pregnancyWeek.present
          ? data.pregnancyWeek.value
          : this.pregnancyWeek,
      durationSeconds: data.durationSeconds.present
          ? data.durationSeconds.value
          : this.durationSeconds,
      exercisesCompleted: data.exercisesCompleted.present
          ? data.exercisesCompleted.value
          : this.exercisesCompleted,
      exercisesSkipped: data.exercisesSkipped.present
          ? data.exercisesSkipped.value
          : this.exercisesSkipped,
      rpeScore: data.rpeScore.present ? data.rpeScore.value : this.rpeScore,
      reducedIntensityUsed: data.reducedIntensityUsed.present
          ? data.reducedIntensityUsed.value
          : this.reducedIntensityUsed,
      feelingAfter: data.feelingAfter.present
          ? data.feelingAfter.value
          : this.feelingAfter,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutLog(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('sessionTitleAr: $sessionTitleAr, ')
          ..write('sessionType: $sessionType, ')
          ..write('pregnancyWeek: $pregnancyWeek, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('exercisesCompleted: $exercisesCompleted, ')
          ..write('exercisesSkipped: $exercisesSkipped, ')
          ..write('rpeScore: $rpeScore, ')
          ..write('reducedIntensityUsed: $reducedIntensityUsed, ')
          ..write('feelingAfter: $feelingAfter, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sessionId,
    sessionTitleAr,
    sessionType,
    pregnancyWeek,
    durationSeconds,
    exercisesCompleted,
    exercisesSkipped,
    rpeScore,
    reducedIntensityUsed,
    feelingAfter,
    completedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutLog &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.sessionTitleAr == this.sessionTitleAr &&
          other.sessionType == this.sessionType &&
          other.pregnancyWeek == this.pregnancyWeek &&
          other.durationSeconds == this.durationSeconds &&
          other.exercisesCompleted == this.exercisesCompleted &&
          other.exercisesSkipped == this.exercisesSkipped &&
          other.rpeScore == this.rpeScore &&
          other.reducedIntensityUsed == this.reducedIntensityUsed &&
          other.feelingAfter == this.feelingAfter &&
          other.completedAt == this.completedAt);
}

class WorkoutLogsCompanion extends UpdateCompanion<WorkoutLog> {
  final Value<int> id;
  final Value<String> sessionId;
  final Value<String> sessionTitleAr;
  final Value<String> sessionType;
  final Value<int> pregnancyWeek;
  final Value<int> durationSeconds;
  final Value<int> exercisesCompleted;
  final Value<int> exercisesSkipped;
  final Value<int?> rpeScore;
  final Value<bool> reducedIntensityUsed;
  final Value<String?> feelingAfter;
  final Value<DateTime> completedAt;
  const WorkoutLogsCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.sessionTitleAr = const Value.absent(),
    this.sessionType = const Value.absent(),
    this.pregnancyWeek = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.exercisesCompleted = const Value.absent(),
    this.exercisesSkipped = const Value.absent(),
    this.rpeScore = const Value.absent(),
    this.reducedIntensityUsed = const Value.absent(),
    this.feelingAfter = const Value.absent(),
    this.completedAt = const Value.absent(),
  });
  WorkoutLogsCompanion.insert({
    this.id = const Value.absent(),
    required String sessionId,
    required String sessionTitleAr,
    required String sessionType,
    required int pregnancyWeek,
    required int durationSeconds,
    required int exercisesCompleted,
    required int exercisesSkipped,
    this.rpeScore = const Value.absent(),
    this.reducedIntensityUsed = const Value.absent(),
    this.feelingAfter = const Value.absent(),
    required DateTime completedAt,
  }) : sessionId = Value(sessionId),
       sessionTitleAr = Value(sessionTitleAr),
       sessionType = Value(sessionType),
       pregnancyWeek = Value(pregnancyWeek),
       durationSeconds = Value(durationSeconds),
       exercisesCompleted = Value(exercisesCompleted),
       exercisesSkipped = Value(exercisesSkipped),
       completedAt = Value(completedAt);
  static Insertable<WorkoutLog> custom({
    Expression<int>? id,
    Expression<String>? sessionId,
    Expression<String>? sessionTitleAr,
    Expression<String>? sessionType,
    Expression<int>? pregnancyWeek,
    Expression<int>? durationSeconds,
    Expression<int>? exercisesCompleted,
    Expression<int>? exercisesSkipped,
    Expression<int>? rpeScore,
    Expression<bool>? reducedIntensityUsed,
    Expression<String>? feelingAfter,
    Expression<DateTime>? completedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (sessionTitleAr != null) 'session_title_ar': sessionTitleAr,
      if (sessionType != null) 'session_type': sessionType,
      if (pregnancyWeek != null) 'pregnancy_week': pregnancyWeek,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
      if (exercisesCompleted != null) 'exercises_completed': exercisesCompleted,
      if (exercisesSkipped != null) 'exercises_skipped': exercisesSkipped,
      if (rpeScore != null) 'rpe_score': rpeScore,
      if (reducedIntensityUsed != null)
        'reduced_intensity_used': reducedIntensityUsed,
      if (feelingAfter != null) 'feeling_after': feelingAfter,
      if (completedAt != null) 'completed_at': completedAt,
    });
  }

  WorkoutLogsCompanion copyWith({
    Value<int>? id,
    Value<String>? sessionId,
    Value<String>? sessionTitleAr,
    Value<String>? sessionType,
    Value<int>? pregnancyWeek,
    Value<int>? durationSeconds,
    Value<int>? exercisesCompleted,
    Value<int>? exercisesSkipped,
    Value<int?>? rpeScore,
    Value<bool>? reducedIntensityUsed,
    Value<String?>? feelingAfter,
    Value<DateTime>? completedAt,
  }) {
    return WorkoutLogsCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      sessionTitleAr: sessionTitleAr ?? this.sessionTitleAr,
      sessionType: sessionType ?? this.sessionType,
      pregnancyWeek: pregnancyWeek ?? this.pregnancyWeek,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      exercisesCompleted: exercisesCompleted ?? this.exercisesCompleted,
      exercisesSkipped: exercisesSkipped ?? this.exercisesSkipped,
      rpeScore: rpeScore ?? this.rpeScore,
      reducedIntensityUsed: reducedIntensityUsed ?? this.reducedIntensityUsed,
      feelingAfter: feelingAfter ?? this.feelingAfter,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (sessionTitleAr.present) {
      map['session_title_ar'] = Variable<String>(sessionTitleAr.value);
    }
    if (sessionType.present) {
      map['session_type'] = Variable<String>(sessionType.value);
    }
    if (pregnancyWeek.present) {
      map['pregnancy_week'] = Variable<int>(pregnancyWeek.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<int>(durationSeconds.value);
    }
    if (exercisesCompleted.present) {
      map['exercises_completed'] = Variable<int>(exercisesCompleted.value);
    }
    if (exercisesSkipped.present) {
      map['exercises_skipped'] = Variable<int>(exercisesSkipped.value);
    }
    if (rpeScore.present) {
      map['rpe_score'] = Variable<int>(rpeScore.value);
    }
    if (reducedIntensityUsed.present) {
      map['reduced_intensity_used'] = Variable<bool>(
        reducedIntensityUsed.value,
      );
    }
    if (feelingAfter.present) {
      map['feeling_after'] = Variable<String>(feelingAfter.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutLogsCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('sessionTitleAr: $sessionTitleAr, ')
          ..write('sessionType: $sessionType, ')
          ..write('pregnancyWeek: $pregnancyWeek, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('exercisesCompleted: $exercisesCompleted, ')
          ..write('exercisesSkipped: $exercisesSkipped, ')
          ..write('rpeScore: $rpeScore, ')
          ..write('reducedIntensityUsed: $reducedIntensityUsed, ')
          ..write('feelingAfter: $feelingAfter, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }
}

class $SafetyAcknowledgmentsTable extends SafetyAcknowledgments
    with TableInfo<$SafetyAcknowledgmentsTable, SafetyAcknowledgment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SafetyAcknowledgmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _disclaimerVersionMeta = const VerificationMeta(
    'disclaimerVersion',
  );
  @override
  late final GeneratedColumn<String> disclaimerVersion =
      GeneratedColumn<String>(
        'disclaimer_version',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _gaqpAnswersJsonMeta = const VerificationMeta(
    'gaqpAnswersJson',
  );
  @override
  late final GeneratedColumn<String> gaqpAnswersJson = GeneratedColumn<String>(
    'gaqp_answers_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _acknowledgedAtMeta = const VerificationMeta(
    'acknowledgedAt',
  );
  @override
  late final GeneratedColumn<DateTime> acknowledgedAt =
      GeneratedColumn<DateTime>(
        'acknowledged_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    disclaimerVersion,
    gaqpAnswersJson,
    acknowledgedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'safety_acknowledgments';
  @override
  VerificationContext validateIntegrity(
    Insertable<SafetyAcknowledgment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('disclaimer_version')) {
      context.handle(
        _disclaimerVersionMeta,
        disclaimerVersion.isAcceptableOrUnknown(
          data['disclaimer_version']!,
          _disclaimerVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_disclaimerVersionMeta);
    }
    if (data.containsKey('gaqp_answers_json')) {
      context.handle(
        _gaqpAnswersJsonMeta,
        gaqpAnswersJson.isAcceptableOrUnknown(
          data['gaqp_answers_json']!,
          _gaqpAnswersJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gaqpAnswersJsonMeta);
    }
    if (data.containsKey('acknowledged_at')) {
      context.handle(
        _acknowledgedAtMeta,
        acknowledgedAt.isAcceptableOrUnknown(
          data['acknowledged_at']!,
          _acknowledgedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_acknowledgedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SafetyAcknowledgment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SafetyAcknowledgment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      disclaimerVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}disclaimer_version'],
      )!,
      gaqpAnswersJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gaqp_answers_json'],
      )!,
      acknowledgedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}acknowledged_at'],
      )!,
    );
  }

  @override
  $SafetyAcknowledgmentsTable createAlias(String alias) {
    return $SafetyAcknowledgmentsTable(attachedDatabase, alias);
  }
}

class SafetyAcknowledgment extends DataClass
    implements Insertable<SafetyAcknowledgment> {
  final int id;
  final String disclaimerVersion;
  final String gaqpAnswersJson;
  final DateTime acknowledgedAt;
  const SafetyAcknowledgment({
    required this.id,
    required this.disclaimerVersion,
    required this.gaqpAnswersJson,
    required this.acknowledgedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['disclaimer_version'] = Variable<String>(disclaimerVersion);
    map['gaqp_answers_json'] = Variable<String>(gaqpAnswersJson);
    map['acknowledged_at'] = Variable<DateTime>(acknowledgedAt);
    return map;
  }

  SafetyAcknowledgmentsCompanion toCompanion(bool nullToAbsent) {
    return SafetyAcknowledgmentsCompanion(
      id: Value(id),
      disclaimerVersion: Value(disclaimerVersion),
      gaqpAnswersJson: Value(gaqpAnswersJson),
      acknowledgedAt: Value(acknowledgedAt),
    );
  }

  factory SafetyAcknowledgment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SafetyAcknowledgment(
      id: serializer.fromJson<int>(json['id']),
      disclaimerVersion: serializer.fromJson<String>(json['disclaimerVersion']),
      gaqpAnswersJson: serializer.fromJson<String>(json['gaqpAnswersJson']),
      acknowledgedAt: serializer.fromJson<DateTime>(json['acknowledgedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'disclaimerVersion': serializer.toJson<String>(disclaimerVersion),
      'gaqpAnswersJson': serializer.toJson<String>(gaqpAnswersJson),
      'acknowledgedAt': serializer.toJson<DateTime>(acknowledgedAt),
    };
  }

  SafetyAcknowledgment copyWith({
    int? id,
    String? disclaimerVersion,
    String? gaqpAnswersJson,
    DateTime? acknowledgedAt,
  }) => SafetyAcknowledgment(
    id: id ?? this.id,
    disclaimerVersion: disclaimerVersion ?? this.disclaimerVersion,
    gaqpAnswersJson: gaqpAnswersJson ?? this.gaqpAnswersJson,
    acknowledgedAt: acknowledgedAt ?? this.acknowledgedAt,
  );
  SafetyAcknowledgment copyWithCompanion(SafetyAcknowledgmentsCompanion data) {
    return SafetyAcknowledgment(
      id: data.id.present ? data.id.value : this.id,
      disclaimerVersion: data.disclaimerVersion.present
          ? data.disclaimerVersion.value
          : this.disclaimerVersion,
      gaqpAnswersJson: data.gaqpAnswersJson.present
          ? data.gaqpAnswersJson.value
          : this.gaqpAnswersJson,
      acknowledgedAt: data.acknowledgedAt.present
          ? data.acknowledgedAt.value
          : this.acknowledgedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SafetyAcknowledgment(')
          ..write('id: $id, ')
          ..write('disclaimerVersion: $disclaimerVersion, ')
          ..write('gaqpAnswersJson: $gaqpAnswersJson, ')
          ..write('acknowledgedAt: $acknowledgedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, disclaimerVersion, gaqpAnswersJson, acknowledgedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SafetyAcknowledgment &&
          other.id == this.id &&
          other.disclaimerVersion == this.disclaimerVersion &&
          other.gaqpAnswersJson == this.gaqpAnswersJson &&
          other.acknowledgedAt == this.acknowledgedAt);
}

class SafetyAcknowledgmentsCompanion
    extends UpdateCompanion<SafetyAcknowledgment> {
  final Value<int> id;
  final Value<String> disclaimerVersion;
  final Value<String> gaqpAnswersJson;
  final Value<DateTime> acknowledgedAt;
  const SafetyAcknowledgmentsCompanion({
    this.id = const Value.absent(),
    this.disclaimerVersion = const Value.absent(),
    this.gaqpAnswersJson = const Value.absent(),
    this.acknowledgedAt = const Value.absent(),
  });
  SafetyAcknowledgmentsCompanion.insert({
    this.id = const Value.absent(),
    required String disclaimerVersion,
    required String gaqpAnswersJson,
    required DateTime acknowledgedAt,
  }) : disclaimerVersion = Value(disclaimerVersion),
       gaqpAnswersJson = Value(gaqpAnswersJson),
       acknowledgedAt = Value(acknowledgedAt);
  static Insertable<SafetyAcknowledgment> custom({
    Expression<int>? id,
    Expression<String>? disclaimerVersion,
    Expression<String>? gaqpAnswersJson,
    Expression<DateTime>? acknowledgedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (disclaimerVersion != null) 'disclaimer_version': disclaimerVersion,
      if (gaqpAnswersJson != null) 'gaqp_answers_json': gaqpAnswersJson,
      if (acknowledgedAt != null) 'acknowledged_at': acknowledgedAt,
    });
  }

  SafetyAcknowledgmentsCompanion copyWith({
    Value<int>? id,
    Value<String>? disclaimerVersion,
    Value<String>? gaqpAnswersJson,
    Value<DateTime>? acknowledgedAt,
  }) {
    return SafetyAcknowledgmentsCompanion(
      id: id ?? this.id,
      disclaimerVersion: disclaimerVersion ?? this.disclaimerVersion,
      gaqpAnswersJson: gaqpAnswersJson ?? this.gaqpAnswersJson,
      acknowledgedAt: acknowledgedAt ?? this.acknowledgedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (disclaimerVersion.present) {
      map['disclaimer_version'] = Variable<String>(disclaimerVersion.value);
    }
    if (gaqpAnswersJson.present) {
      map['gaqp_answers_json'] = Variable<String>(gaqpAnswersJson.value);
    }
    if (acknowledgedAt.present) {
      map['acknowledged_at'] = Variable<DateTime>(acknowledgedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SafetyAcknowledgmentsCompanion(')
          ..write('id: $id, ')
          ..write('disclaimerVersion: $disclaimerVersion, ')
          ..write('gaqpAnswersJson: $gaqpAnswersJson, ')
          ..write('acknowledgedAt: $acknowledgedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UserProfilesTable userProfiles = $UserProfilesTable(this);
  late final $DailyCheckInsTable dailyCheckIns = $DailyCheckInsTable(this);
  late final $WorkoutLogsTable workoutLogs = $WorkoutLogsTable(this);
  late final $SafetyAcknowledgmentsTable safetyAcknowledgments =
      $SafetyAcknowledgmentsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    userProfiles,
    dailyCheckIns,
    workoutLogs,
    safetyAcknowledgments,
  ];
}

typedef $$UserProfilesTableCreateCompanionBuilder =
    UserProfilesCompanion Function({
      Value<int> id,
      Value<bool> isPregnant,
      Value<DateTime?> estimatedDueDate,
      required DateTime stageStartDate,
      Value<String> goalsJson,
      Value<String> fitnessLevel,
      Value<String> initialEnergy,
      Value<String> painAreasJson,
      Value<String> equipmentJson,
      Value<bool> disclaimerAccepted,
      Value<DateTime?> disclaimerAcceptedAt,
      Value<bool> gaqpFlagged,
      Value<bool> doctorClearedConfirmed,
      Value<bool> onboardingCompleted,
      Value<bool> audioEnabled,
      Value<bool> hapticsEnabled,
      Value<bool> remindersEnabled,
      Value<int> reminderHour,
      Value<int> reminderMinute,
      Value<String> themeMode,
      Value<int> weeklyTargetDays,
      Value<String?> languageCode,
      Value<DateTime?> lastDonationPromptAt,
      Value<int> donationPromptCount,
      Value<bool> donationOptOut,
    });
typedef $$UserProfilesTableUpdateCompanionBuilder =
    UserProfilesCompanion Function({
      Value<int> id,
      Value<bool> isPregnant,
      Value<DateTime?> estimatedDueDate,
      Value<DateTime> stageStartDate,
      Value<String> goalsJson,
      Value<String> fitnessLevel,
      Value<String> initialEnergy,
      Value<String> painAreasJson,
      Value<String> equipmentJson,
      Value<bool> disclaimerAccepted,
      Value<DateTime?> disclaimerAcceptedAt,
      Value<bool> gaqpFlagged,
      Value<bool> doctorClearedConfirmed,
      Value<bool> onboardingCompleted,
      Value<bool> audioEnabled,
      Value<bool> hapticsEnabled,
      Value<bool> remindersEnabled,
      Value<int> reminderHour,
      Value<int> reminderMinute,
      Value<String> themeMode,
      Value<int> weeklyTargetDays,
      Value<String?> languageCode,
      Value<DateTime?> lastDonationPromptAt,
      Value<int> donationPromptCount,
      Value<bool> donationOptOut,
    });

class $$UserProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPregnant => $composableBuilder(
    column: $table.isPregnant,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get estimatedDueDate => $composableBuilder(
    column: $table.estimatedDueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get stageStartDate => $composableBuilder(
    column: $table.stageStartDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get goalsJson => $composableBuilder(
    column: $table.goalsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fitnessLevel => $composableBuilder(
    column: $table.fitnessLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get initialEnergy => $composableBuilder(
    column: $table.initialEnergy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get painAreasJson => $composableBuilder(
    column: $table.painAreasJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get equipmentJson => $composableBuilder(
    column: $table.equipmentJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get disclaimerAccepted => $composableBuilder(
    column: $table.disclaimerAccepted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get disclaimerAcceptedAt => $composableBuilder(
    column: $table.disclaimerAcceptedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get gaqpFlagged => $composableBuilder(
    column: $table.gaqpFlagged,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get doctorClearedConfirmed => $composableBuilder(
    column: $table.doctorClearedConfirmed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get audioEnabled => $composableBuilder(
    column: $table.audioEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hapticsEnabled => $composableBuilder(
    column: $table.hapticsEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get remindersEnabled => $composableBuilder(
    column: $table.remindersEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderHour => $composableBuilder(
    column: $table.reminderHour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderMinute => $composableBuilder(
    column: $table.reminderMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weeklyTargetDays => $composableBuilder(
    column: $table.weeklyTargetDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastDonationPromptAt => $composableBuilder(
    column: $table.lastDonationPromptAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get donationPromptCount => $composableBuilder(
    column: $table.donationPromptCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get donationOptOut => $composableBuilder(
    column: $table.donationOptOut,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPregnant => $composableBuilder(
    column: $table.isPregnant,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get estimatedDueDate => $composableBuilder(
    column: $table.estimatedDueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get stageStartDate => $composableBuilder(
    column: $table.stageStartDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get goalsJson => $composableBuilder(
    column: $table.goalsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fitnessLevel => $composableBuilder(
    column: $table.fitnessLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get initialEnergy => $composableBuilder(
    column: $table.initialEnergy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get painAreasJson => $composableBuilder(
    column: $table.painAreasJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get equipmentJson => $composableBuilder(
    column: $table.equipmentJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get disclaimerAccepted => $composableBuilder(
    column: $table.disclaimerAccepted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get disclaimerAcceptedAt => $composableBuilder(
    column: $table.disclaimerAcceptedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get gaqpFlagged => $composableBuilder(
    column: $table.gaqpFlagged,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get doctorClearedConfirmed => $composableBuilder(
    column: $table.doctorClearedConfirmed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get audioEnabled => $composableBuilder(
    column: $table.audioEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hapticsEnabled => $composableBuilder(
    column: $table.hapticsEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get remindersEnabled => $composableBuilder(
    column: $table.remindersEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderHour => $composableBuilder(
    column: $table.reminderHour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderMinute => $composableBuilder(
    column: $table.reminderMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weeklyTargetDays => $composableBuilder(
    column: $table.weeklyTargetDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastDonationPromptAt => $composableBuilder(
    column: $table.lastDonationPromptAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get donationPromptCount => $composableBuilder(
    column: $table.donationPromptCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get donationOptOut => $composableBuilder(
    column: $table.donationOptOut,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get isPregnant => $composableBuilder(
    column: $table.isPregnant,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get estimatedDueDate => $composableBuilder(
    column: $table.estimatedDueDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get stageStartDate => $composableBuilder(
    column: $table.stageStartDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get goalsJson =>
      $composableBuilder(column: $table.goalsJson, builder: (column) => column);

  GeneratedColumn<String> get fitnessLevel => $composableBuilder(
    column: $table.fitnessLevel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get initialEnergy => $composableBuilder(
    column: $table.initialEnergy,
    builder: (column) => column,
  );

  GeneratedColumn<String> get painAreasJson => $composableBuilder(
    column: $table.painAreasJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get equipmentJson => $composableBuilder(
    column: $table.equipmentJson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get disclaimerAccepted => $composableBuilder(
    column: $table.disclaimerAccepted,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get disclaimerAcceptedAt => $composableBuilder(
    column: $table.disclaimerAcceptedAt,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get gaqpFlagged => $composableBuilder(
    column: $table.gaqpFlagged,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get doctorClearedConfirmed => $composableBuilder(
    column: $table.doctorClearedConfirmed,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get audioEnabled => $composableBuilder(
    column: $table.audioEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hapticsEnabled => $composableBuilder(
    column: $table.hapticsEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get remindersEnabled => $composableBuilder(
    column: $table.remindersEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reminderHour => $composableBuilder(
    column: $table.reminderHour,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reminderMinute => $composableBuilder(
    column: $table.reminderMinute,
    builder: (column) => column,
  );

  GeneratedColumn<String> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => column);

  GeneratedColumn<int> get weeklyTargetDays => $composableBuilder(
    column: $table.weeklyTargetDays,
    builder: (column) => column,
  );

  GeneratedColumn<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastDonationPromptAt => $composableBuilder(
    column: $table.lastDonationPromptAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get donationPromptCount => $composableBuilder(
    column: $table.donationPromptCount,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get donationOptOut => $composableBuilder(
    column: $table.donationOptOut,
    builder: (column) => column,
  );
}

class $$UserProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserProfilesTable,
          UserProfile,
          $$UserProfilesTableFilterComposer,
          $$UserProfilesTableOrderingComposer,
          $$UserProfilesTableAnnotationComposer,
          $$UserProfilesTableCreateCompanionBuilder,
          $$UserProfilesTableUpdateCompanionBuilder,
          (
            UserProfile,
            BaseReferences<_$AppDatabase, $UserProfilesTable, UserProfile>,
          ),
          UserProfile,
          PrefetchHooks Function()
        > {
  $$UserProfilesTableTableManager(_$AppDatabase db, $UserProfilesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> isPregnant = const Value.absent(),
                Value<DateTime?> estimatedDueDate = const Value.absent(),
                Value<DateTime> stageStartDate = const Value.absent(),
                Value<String> goalsJson = const Value.absent(),
                Value<String> fitnessLevel = const Value.absent(),
                Value<String> initialEnergy = const Value.absent(),
                Value<String> painAreasJson = const Value.absent(),
                Value<String> equipmentJson = const Value.absent(),
                Value<bool> disclaimerAccepted = const Value.absent(),
                Value<DateTime?> disclaimerAcceptedAt = const Value.absent(),
                Value<bool> gaqpFlagged = const Value.absent(),
                Value<bool> doctorClearedConfirmed = const Value.absent(),
                Value<bool> onboardingCompleted = const Value.absent(),
                Value<bool> audioEnabled = const Value.absent(),
                Value<bool> hapticsEnabled = const Value.absent(),
                Value<bool> remindersEnabled = const Value.absent(),
                Value<int> reminderHour = const Value.absent(),
                Value<int> reminderMinute = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<int> weeklyTargetDays = const Value.absent(),
                Value<String?> languageCode = const Value.absent(),
                Value<DateTime?> lastDonationPromptAt = const Value.absent(),
                Value<int> donationPromptCount = const Value.absent(),
                Value<bool> donationOptOut = const Value.absent(),
              }) => UserProfilesCompanion(
                id: id,
                isPregnant: isPregnant,
                estimatedDueDate: estimatedDueDate,
                stageStartDate: stageStartDate,
                goalsJson: goalsJson,
                fitnessLevel: fitnessLevel,
                initialEnergy: initialEnergy,
                painAreasJson: painAreasJson,
                equipmentJson: equipmentJson,
                disclaimerAccepted: disclaimerAccepted,
                disclaimerAcceptedAt: disclaimerAcceptedAt,
                gaqpFlagged: gaqpFlagged,
                doctorClearedConfirmed: doctorClearedConfirmed,
                onboardingCompleted: onboardingCompleted,
                audioEnabled: audioEnabled,
                hapticsEnabled: hapticsEnabled,
                remindersEnabled: remindersEnabled,
                reminderHour: reminderHour,
                reminderMinute: reminderMinute,
                themeMode: themeMode,
                weeklyTargetDays: weeklyTargetDays,
                languageCode: languageCode,
                lastDonationPromptAt: lastDonationPromptAt,
                donationPromptCount: donationPromptCount,
                donationOptOut: donationOptOut,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> isPregnant = const Value.absent(),
                Value<DateTime?> estimatedDueDate = const Value.absent(),
                required DateTime stageStartDate,
                Value<String> goalsJson = const Value.absent(),
                Value<String> fitnessLevel = const Value.absent(),
                Value<String> initialEnergy = const Value.absent(),
                Value<String> painAreasJson = const Value.absent(),
                Value<String> equipmentJson = const Value.absent(),
                Value<bool> disclaimerAccepted = const Value.absent(),
                Value<DateTime?> disclaimerAcceptedAt = const Value.absent(),
                Value<bool> gaqpFlagged = const Value.absent(),
                Value<bool> doctorClearedConfirmed = const Value.absent(),
                Value<bool> onboardingCompleted = const Value.absent(),
                Value<bool> audioEnabled = const Value.absent(),
                Value<bool> hapticsEnabled = const Value.absent(),
                Value<bool> remindersEnabled = const Value.absent(),
                Value<int> reminderHour = const Value.absent(),
                Value<int> reminderMinute = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<int> weeklyTargetDays = const Value.absent(),
                Value<String?> languageCode = const Value.absent(),
                Value<DateTime?> lastDonationPromptAt = const Value.absent(),
                Value<int> donationPromptCount = const Value.absent(),
                Value<bool> donationOptOut = const Value.absent(),
              }) => UserProfilesCompanion.insert(
                id: id,
                isPregnant: isPregnant,
                estimatedDueDate: estimatedDueDate,
                stageStartDate: stageStartDate,
                goalsJson: goalsJson,
                fitnessLevel: fitnessLevel,
                initialEnergy: initialEnergy,
                painAreasJson: painAreasJson,
                equipmentJson: equipmentJson,
                disclaimerAccepted: disclaimerAccepted,
                disclaimerAcceptedAt: disclaimerAcceptedAt,
                gaqpFlagged: gaqpFlagged,
                doctorClearedConfirmed: doctorClearedConfirmed,
                onboardingCompleted: onboardingCompleted,
                audioEnabled: audioEnabled,
                hapticsEnabled: hapticsEnabled,
                remindersEnabled: remindersEnabled,
                reminderHour: reminderHour,
                reminderMinute: reminderMinute,
                themeMode: themeMode,
                weeklyTargetDays: weeklyTargetDays,
                languageCode: languageCode,
                lastDonationPromptAt: lastDonationPromptAt,
                donationPromptCount: donationPromptCount,
                donationOptOut: donationOptOut,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserProfilesTable,
      UserProfile,
      $$UserProfilesTableFilterComposer,
      $$UserProfilesTableOrderingComposer,
      $$UserProfilesTableAnnotationComposer,
      $$UserProfilesTableCreateCompanionBuilder,
      $$UserProfilesTableUpdateCompanionBuilder,
      (
        UserProfile,
        BaseReferences<_$AppDatabase, $UserProfilesTable, UserProfile>,
      ),
      UserProfile,
      PrefetchHooks Function()
    >;
typedef $$DailyCheckInsTableCreateCompanionBuilder =
    DailyCheckInsCompanion Function({
      Value<int> id,
      required DateTime date,
      required String energyLevel,
      Value<String> discomfortAreasJson,
      Value<String?> mood,
      required DateTime createdAt,
    });
typedef $$DailyCheckInsTableUpdateCompanionBuilder =
    DailyCheckInsCompanion Function({
      Value<int> id,
      Value<DateTime> date,
      Value<String> energyLevel,
      Value<String> discomfortAreasJson,
      Value<String?> mood,
      Value<DateTime> createdAt,
    });

class $$DailyCheckInsTableFilterComposer
    extends Composer<_$AppDatabase, $DailyCheckInsTable> {
  $$DailyCheckInsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get energyLevel => $composableBuilder(
    column: $table.energyLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get discomfortAreasJson => $composableBuilder(
    column: $table.discomfortAreasJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mood => $composableBuilder(
    column: $table.mood,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DailyCheckInsTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyCheckInsTable> {
  $$DailyCheckInsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get energyLevel => $composableBuilder(
    column: $table.energyLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get discomfortAreasJson => $composableBuilder(
    column: $table.discomfortAreasJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mood => $composableBuilder(
    column: $table.mood,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DailyCheckInsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyCheckInsTable> {
  $$DailyCheckInsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get energyLevel => $composableBuilder(
    column: $table.energyLevel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get discomfortAreasJson => $composableBuilder(
    column: $table.discomfortAreasJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mood =>
      $composableBuilder(column: $table.mood, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$DailyCheckInsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DailyCheckInsTable,
          DailyCheckIn,
          $$DailyCheckInsTableFilterComposer,
          $$DailyCheckInsTableOrderingComposer,
          $$DailyCheckInsTableAnnotationComposer,
          $$DailyCheckInsTableCreateCompanionBuilder,
          $$DailyCheckInsTableUpdateCompanionBuilder,
          (
            DailyCheckIn,
            BaseReferences<_$AppDatabase, $DailyCheckInsTable, DailyCheckIn>,
          ),
          DailyCheckIn,
          PrefetchHooks Function()
        > {
  $$DailyCheckInsTableTableManager(_$AppDatabase db, $DailyCheckInsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyCheckInsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyCheckInsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyCheckInsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<String> energyLevel = const Value.absent(),
                Value<String> discomfortAreasJson = const Value.absent(),
                Value<String?> mood = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => DailyCheckInsCompanion(
                id: id,
                date: date,
                energyLevel: energyLevel,
                discomfortAreasJson: discomfortAreasJson,
                mood: mood,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime date,
                required String energyLevel,
                Value<String> discomfortAreasJson = const Value.absent(),
                Value<String?> mood = const Value.absent(),
                required DateTime createdAt,
              }) => DailyCheckInsCompanion.insert(
                id: id,
                date: date,
                energyLevel: energyLevel,
                discomfortAreasJson: discomfortAreasJson,
                mood: mood,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DailyCheckInsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DailyCheckInsTable,
      DailyCheckIn,
      $$DailyCheckInsTableFilterComposer,
      $$DailyCheckInsTableOrderingComposer,
      $$DailyCheckInsTableAnnotationComposer,
      $$DailyCheckInsTableCreateCompanionBuilder,
      $$DailyCheckInsTableUpdateCompanionBuilder,
      (
        DailyCheckIn,
        BaseReferences<_$AppDatabase, $DailyCheckInsTable, DailyCheckIn>,
      ),
      DailyCheckIn,
      PrefetchHooks Function()
    >;
typedef $$WorkoutLogsTableCreateCompanionBuilder =
    WorkoutLogsCompanion Function({
      Value<int> id,
      required String sessionId,
      required String sessionTitleAr,
      required String sessionType,
      required int pregnancyWeek,
      required int durationSeconds,
      required int exercisesCompleted,
      required int exercisesSkipped,
      Value<int?> rpeScore,
      Value<bool> reducedIntensityUsed,
      Value<String?> feelingAfter,
      required DateTime completedAt,
    });
typedef $$WorkoutLogsTableUpdateCompanionBuilder =
    WorkoutLogsCompanion Function({
      Value<int> id,
      Value<String> sessionId,
      Value<String> sessionTitleAr,
      Value<String> sessionType,
      Value<int> pregnancyWeek,
      Value<int> durationSeconds,
      Value<int> exercisesCompleted,
      Value<int> exercisesSkipped,
      Value<int?> rpeScore,
      Value<bool> reducedIntensityUsed,
      Value<String?> feelingAfter,
      Value<DateTime> completedAt,
    });

class $$WorkoutLogsTableFilterComposer
    extends Composer<_$AppDatabase, $WorkoutLogsTable> {
  $$WorkoutLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sessionTitleAr => $composableBuilder(
    column: $table.sessionTitleAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sessionType => $composableBuilder(
    column: $table.sessionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pregnancyWeek => $composableBuilder(
    column: $table.pregnancyWeek,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get exercisesCompleted => $composableBuilder(
    column: $table.exercisesCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get exercisesSkipped => $composableBuilder(
    column: $table.exercisesSkipped,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rpeScore => $composableBuilder(
    column: $table.rpeScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get reducedIntensityUsed => $composableBuilder(
    column: $table.reducedIntensityUsed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get feelingAfter => $composableBuilder(
    column: $table.feelingAfter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WorkoutLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkoutLogsTable> {
  $$WorkoutLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sessionTitleAr => $composableBuilder(
    column: $table.sessionTitleAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sessionType => $composableBuilder(
    column: $table.sessionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pregnancyWeek => $composableBuilder(
    column: $table.pregnancyWeek,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get exercisesCompleted => $composableBuilder(
    column: $table.exercisesCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get exercisesSkipped => $composableBuilder(
    column: $table.exercisesSkipped,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rpeScore => $composableBuilder(
    column: $table.rpeScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get reducedIntensityUsed => $composableBuilder(
    column: $table.reducedIntensityUsed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get feelingAfter => $composableBuilder(
    column: $table.feelingAfter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WorkoutLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkoutLogsTable> {
  $$WorkoutLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sessionId =>
      $composableBuilder(column: $table.sessionId, builder: (column) => column);

  GeneratedColumn<String> get sessionTitleAr => $composableBuilder(
    column: $table.sessionTitleAr,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sessionType => $composableBuilder(
    column: $table.sessionType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pregnancyWeek => $composableBuilder(
    column: $table.pregnancyWeek,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get exercisesCompleted => $composableBuilder(
    column: $table.exercisesCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<int> get exercisesSkipped => $composableBuilder(
    column: $table.exercisesSkipped,
    builder: (column) => column,
  );

  GeneratedColumn<int> get rpeScore =>
      $composableBuilder(column: $table.rpeScore, builder: (column) => column);

  GeneratedColumn<bool> get reducedIntensityUsed => $composableBuilder(
    column: $table.reducedIntensityUsed,
    builder: (column) => column,
  );

  GeneratedColumn<String> get feelingAfter => $composableBuilder(
    column: $table.feelingAfter,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );
}

class $$WorkoutLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WorkoutLogsTable,
          WorkoutLog,
          $$WorkoutLogsTableFilterComposer,
          $$WorkoutLogsTableOrderingComposer,
          $$WorkoutLogsTableAnnotationComposer,
          $$WorkoutLogsTableCreateCompanionBuilder,
          $$WorkoutLogsTableUpdateCompanionBuilder,
          (
            WorkoutLog,
            BaseReferences<_$AppDatabase, $WorkoutLogsTable, WorkoutLog>,
          ),
          WorkoutLog,
          PrefetchHooks Function()
        > {
  $$WorkoutLogsTableTableManager(_$AppDatabase db, $WorkoutLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkoutLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkoutLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkoutLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<String> sessionTitleAr = const Value.absent(),
                Value<String> sessionType = const Value.absent(),
                Value<int> pregnancyWeek = const Value.absent(),
                Value<int> durationSeconds = const Value.absent(),
                Value<int> exercisesCompleted = const Value.absent(),
                Value<int> exercisesSkipped = const Value.absent(),
                Value<int?> rpeScore = const Value.absent(),
                Value<bool> reducedIntensityUsed = const Value.absent(),
                Value<String?> feelingAfter = const Value.absent(),
                Value<DateTime> completedAt = const Value.absent(),
              }) => WorkoutLogsCompanion(
                id: id,
                sessionId: sessionId,
                sessionTitleAr: sessionTitleAr,
                sessionType: sessionType,
                pregnancyWeek: pregnancyWeek,
                durationSeconds: durationSeconds,
                exercisesCompleted: exercisesCompleted,
                exercisesSkipped: exercisesSkipped,
                rpeScore: rpeScore,
                reducedIntensityUsed: reducedIntensityUsed,
                feelingAfter: feelingAfter,
                completedAt: completedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String sessionId,
                required String sessionTitleAr,
                required String sessionType,
                required int pregnancyWeek,
                required int durationSeconds,
                required int exercisesCompleted,
                required int exercisesSkipped,
                Value<int?> rpeScore = const Value.absent(),
                Value<bool> reducedIntensityUsed = const Value.absent(),
                Value<String?> feelingAfter = const Value.absent(),
                required DateTime completedAt,
              }) => WorkoutLogsCompanion.insert(
                id: id,
                sessionId: sessionId,
                sessionTitleAr: sessionTitleAr,
                sessionType: sessionType,
                pregnancyWeek: pregnancyWeek,
                durationSeconds: durationSeconds,
                exercisesCompleted: exercisesCompleted,
                exercisesSkipped: exercisesSkipped,
                rpeScore: rpeScore,
                reducedIntensityUsed: reducedIntensityUsed,
                feelingAfter: feelingAfter,
                completedAt: completedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WorkoutLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WorkoutLogsTable,
      WorkoutLog,
      $$WorkoutLogsTableFilterComposer,
      $$WorkoutLogsTableOrderingComposer,
      $$WorkoutLogsTableAnnotationComposer,
      $$WorkoutLogsTableCreateCompanionBuilder,
      $$WorkoutLogsTableUpdateCompanionBuilder,
      (
        WorkoutLog,
        BaseReferences<_$AppDatabase, $WorkoutLogsTable, WorkoutLog>,
      ),
      WorkoutLog,
      PrefetchHooks Function()
    >;
typedef $$SafetyAcknowledgmentsTableCreateCompanionBuilder =
    SafetyAcknowledgmentsCompanion Function({
      Value<int> id,
      required String disclaimerVersion,
      required String gaqpAnswersJson,
      required DateTime acknowledgedAt,
    });
typedef $$SafetyAcknowledgmentsTableUpdateCompanionBuilder =
    SafetyAcknowledgmentsCompanion Function({
      Value<int> id,
      Value<String> disclaimerVersion,
      Value<String> gaqpAnswersJson,
      Value<DateTime> acknowledgedAt,
    });

class $$SafetyAcknowledgmentsTableFilterComposer
    extends Composer<_$AppDatabase, $SafetyAcknowledgmentsTable> {
  $$SafetyAcknowledgmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get disclaimerVersion => $composableBuilder(
    column: $table.disclaimerVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gaqpAnswersJson => $composableBuilder(
    column: $table.gaqpAnswersJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get acknowledgedAt => $composableBuilder(
    column: $table.acknowledgedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SafetyAcknowledgmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $SafetyAcknowledgmentsTable> {
  $$SafetyAcknowledgmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get disclaimerVersion => $composableBuilder(
    column: $table.disclaimerVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gaqpAnswersJson => $composableBuilder(
    column: $table.gaqpAnswersJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get acknowledgedAt => $composableBuilder(
    column: $table.acknowledgedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SafetyAcknowledgmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SafetyAcknowledgmentsTable> {
  $$SafetyAcknowledgmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get disclaimerVersion => $composableBuilder(
    column: $table.disclaimerVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get gaqpAnswersJson => $composableBuilder(
    column: $table.gaqpAnswersJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get acknowledgedAt => $composableBuilder(
    column: $table.acknowledgedAt,
    builder: (column) => column,
  );
}

class $$SafetyAcknowledgmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SafetyAcknowledgmentsTable,
          SafetyAcknowledgment,
          $$SafetyAcknowledgmentsTableFilterComposer,
          $$SafetyAcknowledgmentsTableOrderingComposer,
          $$SafetyAcknowledgmentsTableAnnotationComposer,
          $$SafetyAcknowledgmentsTableCreateCompanionBuilder,
          $$SafetyAcknowledgmentsTableUpdateCompanionBuilder,
          (
            SafetyAcknowledgment,
            BaseReferences<
              _$AppDatabase,
              $SafetyAcknowledgmentsTable,
              SafetyAcknowledgment
            >,
          ),
          SafetyAcknowledgment,
          PrefetchHooks Function()
        > {
  $$SafetyAcknowledgmentsTableTableManager(
    _$AppDatabase db,
    $SafetyAcknowledgmentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SafetyAcknowledgmentsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$SafetyAcknowledgmentsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$SafetyAcknowledgmentsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> disclaimerVersion = const Value.absent(),
                Value<String> gaqpAnswersJson = const Value.absent(),
                Value<DateTime> acknowledgedAt = const Value.absent(),
              }) => SafetyAcknowledgmentsCompanion(
                id: id,
                disclaimerVersion: disclaimerVersion,
                gaqpAnswersJson: gaqpAnswersJson,
                acknowledgedAt: acknowledgedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String disclaimerVersion,
                required String gaqpAnswersJson,
                required DateTime acknowledgedAt,
              }) => SafetyAcknowledgmentsCompanion.insert(
                id: id,
                disclaimerVersion: disclaimerVersion,
                gaqpAnswersJson: gaqpAnswersJson,
                acknowledgedAt: acknowledgedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SafetyAcknowledgmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SafetyAcknowledgmentsTable,
      SafetyAcknowledgment,
      $$SafetyAcknowledgmentsTableFilterComposer,
      $$SafetyAcknowledgmentsTableOrderingComposer,
      $$SafetyAcknowledgmentsTableAnnotationComposer,
      $$SafetyAcknowledgmentsTableCreateCompanionBuilder,
      $$SafetyAcknowledgmentsTableUpdateCompanionBuilder,
      (
        SafetyAcknowledgment,
        BaseReferences<
          _$AppDatabase,
          $SafetyAcknowledgmentsTable,
          SafetyAcknowledgment
        >,
      ),
      SafetyAcknowledgment,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UserProfilesTableTableManager get userProfiles =>
      $$UserProfilesTableTableManager(_db, _db.userProfiles);
  $$DailyCheckInsTableTableManager get dailyCheckIns =>
      $$DailyCheckInsTableTableManager(_db, _db.dailyCheckIns);
  $$WorkoutLogsTableTableManager get workoutLogs =>
      $$WorkoutLogsTableTableManager(_db, _db.workoutLogs);
  $$SafetyAcknowledgmentsTableTableManager get safetyAcknowledgments =>
      $$SafetyAcknowledgmentsTableTableManager(_db, _db.safetyAcknowledgments);
}
