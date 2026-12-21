import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In ar, this message translates to:
  /// **'رفيقة الحمل'**
  String get appTitle;

  /// No description provided for @navToday.
  ///
  /// In ar, this message translates to:
  /// **'اليوم'**
  String get navToday;

  /// No description provided for @navLibrary.
  ///
  /// In ar, this message translates to:
  /// **'التمارين'**
  String get navLibrary;

  /// No description provided for @navProgress.
  ///
  /// In ar, this message translates to:
  /// **'تقدمي'**
  String get navProgress;

  /// No description provided for @navProfile.
  ///
  /// In ar, this message translates to:
  /// **'ملفي'**
  String get navProfile;

  /// No description provided for @warningSignsShort.
  ///
  /// In ar, this message translates to:
  /// **'علامات التوقف'**
  String get warningSignsShort;

  /// No description provided for @warningSignsTooltip.
  ///
  /// In ar, this message translates to:
  /// **'علامات تستدعي التوقف فوراً عن التمرين'**
  String get warningSignsTooltip;

  /// No description provided for @continueBtn.
  ///
  /// In ar, this message translates to:
  /// **'متابعة'**
  String get continueBtn;

  /// No description provided for @backBtn.
  ///
  /// In ar, this message translates to:
  /// **'رجوع'**
  String get backBtn;

  /// No description provided for @startWorkout.
  ///
  /// In ar, this message translates to:
  /// **'ابدئي التمرين'**
  String get startWorkout;

  /// No description provided for @startKegel.
  ///
  /// In ar, this message translates to:
  /// **'ابدئي جلسة كيجل'**
  String get startKegel;

  /// No description provided for @pause.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف مؤقت'**
  String get pause;

  /// No description provided for @resume.
  ///
  /// In ar, this message translates to:
  /// **'متابعة التمرين'**
  String get resume;

  /// No description provided for @skip.
  ///
  /// In ar, this message translates to:
  /// **'تخطي'**
  String get skip;

  /// No description provided for @lowerIntensity.
  ///
  /// In ar, this message translates to:
  /// **'تخفيف الشدة'**
  String get lowerIntensity;

  /// No description provided for @done.
  ///
  /// In ar, this message translates to:
  /// **'تم'**
  String get done;

  /// No description provided for @cancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In ar, this message translates to:
  /// **'حفظ'**
  String get save;

  /// No description provided for @close.
  ///
  /// In ar, this message translates to:
  /// **'إغلاق'**
  String get close;

  /// No description provided for @yes.
  ///
  /// In ar, this message translates to:
  /// **'نعم'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In ar, this message translates to:
  /// **'لا'**
  String get no;

  /// No description provided for @next.
  ///
  /// In ar, this message translates to:
  /// **'التالي'**
  String get next;

  /// No description provided for @inhaleCue.
  ///
  /// In ar, this message translates to:
  /// **'شهيق عميق'**
  String get inhaleCue;

  /// No description provided for @exhaleCue.
  ///
  /// In ar, this message translates to:
  /// **'زفير لطيف'**
  String get exhaleCue;

  /// No description provided for @kegelContractCue.
  ///
  /// In ar, this message translates to:
  /// **'انقباض لطيف'**
  String get kegelContractCue;

  /// No description provided for @kegelRelaxCue.
  ///
  /// In ar, this message translates to:
  /// **'إرخاء كامل'**
  String get kegelRelaxCue;

  /// No description provided for @restTitle.
  ///
  /// In ar, this message translates to:
  /// **'استراحة قصيرة'**
  String get restTitle;

  /// No description provided for @extendRest.
  ///
  /// In ar, this message translates to:
  /// **'+15 ث'**
  String get extendRest;

  /// No description provided for @skipRest.
  ///
  /// In ar, this message translates to:
  /// **'تخطي الراحة'**
  String get skipRest;

  /// No description provided for @talkTestHint.
  ///
  /// In ar, this message translates to:
  /// **'اضبطي شدتكِ لتتمكني من التحدث براحة'**
  String get talkTestHint;

  /// No description provided for @offlineBadge.
  ///
  /// In ar, this message translates to:
  /// **'يعمل بالكامل دون إنترنت'**
  String get offlineBadge;

  /// No description provided for @weeklyGoalLabel.
  ///
  /// In ar, this message translates to:
  /// **'الهدف الأسبوعي الموصى به'**
  String get weeklyGoalLabel;

  /// No description provided for @languageSettingTitle.
  ///
  /// In ar, this message translates to:
  /// **'اللغة / Language'**
  String get languageSettingTitle;

  /// No description provided for @languageArabic.
  ///
  /// In ar, this message translates to:
  /// **'العربية'**
  String get languageArabic;

  /// No description provided for @languageEnglish.
  ///
  /// In ar, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageUpdated.
  ///
  /// In ar, this message translates to:
  /// **'تم تحديث اللغة'**
  String get languageUpdated;

  /// No description provided for @supportTitle.
  ///
  /// In ar, this message translates to:
  /// **'ادعمي التطبيق'**
  String get supportTitle;

  /// No description provided for @supportSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'مجاني بالكامل، دون إعلانات أو تتبّع — بدعمكِ الاختياري يستمر التطوير'**
  String get supportSubtitle;

  /// No description provided for @supportHeroHeading.
  ///
  /// In ar, this message translates to:
  /// **'صُنع بحب وخصوصية تامة'**
  String get supportHeroHeading;

  /// No description provided for @supportHeroBody.
  ///
  /// In ar, this message translates to:
  /// **'«رفيقة الحمل» تطبيق مجاني 100% يعمل دون إنترنت، بدون إعلانات وبدون حسابات أو جمع بيانات. كل التمارين والأدوات مفتوحة دائماً للجميع. إذا ساعدكِ التطبيق، فدعمكِ اللطيف يُساعدني على الاستمرار في تطويره وصيانة Push More ومشاريعي المستقلة الأخرى.'**
  String get supportHeroBody;

  /// No description provided for @supportLiberapay.
  ///
  /// In ar, this message translates to:
  /// **'Liberapay'**
  String get supportLiberapay;

  /// No description provided for @supportLiberapayDesc.
  ///
  /// In ar, this message translates to:
  /// **'دعم متكرر لطيف بدون رسوم إضافية للمنصة'**
  String get supportLiberapayDesc;

  /// No description provided for @supportPatreon.
  ///
  /// In ar, this message translates to:
  /// **'Patreon'**
  String get supportPatreon;

  /// No description provided for @supportPatreonDesc.
  ///
  /// In ar, this message translates to:
  /// **'انضمي كداعمة شهرية لمشاريع Violet Fox Studio'**
  String get supportPatreonDesc;

  /// No description provided for @supportBuyMeACoffee.
  ///
  /// In ar, this message translates to:
  /// **'Buy Me a Coffee'**
  String get supportBuyMeACoffee;

  /// No description provided for @supportBuyMeACoffeeDesc.
  ///
  /// In ar, this message translates to:
  /// **'دعم بسيط وسريع لمرة واحدة'**
  String get supportBuyMeACoffeeDesc;

  /// No description provided for @supportKofi.
  ///
  /// In ar, this message translates to:
  /// **'Ko-fi'**
  String get supportKofi;

  /// No description provided for @supportKofiDesc.
  ///
  /// In ar, this message translates to:
  /// **'دعم مباشر وودّي بدون اقتطاعات على التبرعات'**
  String get supportKofiDesc;

  /// No description provided for @supportLinkCopied.
  ///
  /// In ar, this message translates to:
  /// **'تم نسخ الرابط بنجاح'**
  String get supportLinkCopied;

  /// No description provided for @supportOpenFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر فتح المتصفح، تم نسخ الرابط إلى الحافظة'**
  String get supportOpenFailed;

  /// No description provided for @supportCopyTooltip.
  ///
  /// In ar, this message translates to:
  /// **'نسخ الرابط'**
  String get supportCopyTooltip;

  /// No description provided for @supportNoPressureNote.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد أي التزام إطلاقاً — وجودكِ واستخدامكِ للتطبيق يسعدني دائماً.'**
  String get supportNoPressureNote;

  /// No description provided for @supportReminderTitle.
  ///
  /// In ar, this message translates to:
  /// **'شكراً لوجودكِ هنا'**
  String get supportReminderTitle;

  /// No description provided for @supportReminderBody.
  ///
  /// In ar, this message translates to:
  /// **'لقد أتممتِ عدة جلسات بالفعل! التطبيق مجاني تماماً وبدون إعلانات أو تتبّع. إذا أحببتِ التجربة وترغبين بدعم استمراريته، فمساهمتكِ الاختيارية تعني لي الكثير.'**
  String get supportReminderBody;

  /// No description provided for @supportReminderPrimary.
  ///
  /// In ar, this message translates to:
  /// **'مشاهدة خيارات الدعم'**
  String get supportReminderPrimary;

  /// No description provided for @supportReminderLater.
  ///
  /// In ar, this message translates to:
  /// **'ربما لاحقاً'**
  String get supportReminderLater;

  /// No description provided for @supportReminderNever.
  ///
  /// In ar, this message translates to:
  /// **'عدم التذكير مجدداً'**
  String get supportReminderNever;

  /// No description provided for @aboutTitle.
  ///
  /// In ar, this message translates to:
  /// **'عن المطوّر'**
  String get aboutTitle;

  /// No description provided for @aboutSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'Violet Fox Studio — مطوّر Push More'**
  String get aboutSubtitle;

  /// No description provided for @aboutStudioBadge.
  ///
  /// In ar, this message translates to:
  /// **'مطوّر مستقل · Violet Fox Studio'**
  String get aboutStudioBadge;

  /// No description provided for @aboutHeading.
  ///
  /// In ar, this message translates to:
  /// **'مرحباً، أنا محمد الجَلد'**
  String get aboutHeading;

  /// No description provided for @aboutBio.
  ///
  /// In ar, this message translates to:
  /// **'مطوّر برمجيات مستقل ومؤسس Violet Fox Studio، أُبني تطبيقات صحية ورياضية تضع خصوصية المستخدم أولاً — سريعة، نظيفة، تعمل دون إنترنت، وخالية تماماً من الإعلانات أو التتبّع.'**
  String get aboutBio;

  /// No description provided for @aboutPushMoreTitle.
  ///
  /// In ar, this message translates to:
  /// **'تطبيق Push More'**
  String get aboutPushMoreTitle;

  /// No description provided for @aboutPushMoreTagline.
  ///
  /// In ar, this message translates to:
  /// **'تتبّع التمارين الرياضية بخريطة عضلات ثلاثية الأبعاد دون إنترنت'**
  String get aboutPushMoreTagline;

  /// No description provided for @aboutPushMoreBody.
  ///
  /// In ar, this message translates to:
  /// **'تطبيق أندرويد مستقل ومجاني لتتبّع تمارين القوة ورفع الأثقال: خريطة تشريحية تفاعلية ثلاثية الأبعاد تضم 33 عضلة، وأكثر من 980 تمريناً محفوظاً محلياً، واقتراحات الحمل التدريجي الذكية، وحاسبة الأوزان والألواح، و68 إنجازاً، مع تصدير CSV وPDF دون حسابات أو خوادم.'**
  String get aboutPushMoreBody;

  /// No description provided for @aboutPushMoreWebsite.
  ///
  /// In ar, this message translates to:
  /// **'زيارة موقع Push More'**
  String get aboutPushMoreWebsite;

  /// No description provided for @aboutGithubProfile.
  ///
  /// In ar, this message translates to:
  /// **'حسابي على GitHub'**
  String get aboutGithubProfile;

  /// No description provided for @aboutEmailContact.
  ///
  /// In ar, this message translates to:
  /// **'التواصل عبر البريد الإلكتروني'**
  String get aboutEmailContact;

  /// No description provided for @aboutPrivacyTitle.
  ///
  /// In ar, this message translates to:
  /// **'خصوصيتكِ مضمونة'**
  String get aboutPrivacyTitle;

  /// No description provided for @aboutPrivacyBody.
  ///
  /// In ar, this message translates to:
  /// **'لا يطلب التطبيق إذن الإنترنت، ولا يُرسل أي بيانات عن حملكِ أو تمارينكِ خارج جهازكِ. تُفتح الروابط الخارجية في متصفحكِ فقط عند الضغط عليها.'**
  String get aboutPrivacyBody;

  /// No description provided for @aboutVersionLabel.
  ///
  /// In ar, this message translates to:
  /// **'إصدار التطبيق'**
  String get aboutVersionLabel;

  /// No description provided for @aboutLicensesBtn.
  ///
  /// In ar, this message translates to:
  /// **'تراخيص الخطوط والمصادر المفتوحة'**
  String get aboutLicensesBtn;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
