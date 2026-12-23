import 'dart:async';
import 'package:flutter/material.dart';
import 'screens/all_set_screen.dart';
import 'screens/analyzing_cycle_screen.dart';
import 'screens/birth_year_screen.dart';
import 'screens/choose_plan_screen.dart';
import 'screens/commit_pledge_screen.dart';
import 'screens/cycles_tracked_screen.dart';
import 'screens/doctor_quote_screen.dart';
import 'screens/flo_comparison_screen.dart';
import 'screens/flo_for_partners_screen.dart';
import 'screens/flori_impacts_screen.dart';
import 'screens/flori_intro_screen.dart';
import 'screens/follicular_phase_screen.dart';
import 'screens/gift_offer_screen.dart';
import 'screens/goals_selection_screen.dart';
import 'screens/height_picker_screen.dart';
import 'screens/hello_intro_screen.dart';
import 'screens/home_dashboard_screen.dart';
import 'screens/log_periods_screen.dart';
import 'screens/main_reasons_screen.dart';
import 'screens/name_entry_screen.dart';
import 'screens/nice_to_meet_you_screen.dart';
import 'screens/obgyn_intro_screen.dart';
import 'screens/one_time_offer_screen.dart';
import 'screens/partner_pairing_code_screen.dart';
import 'screens/partner_question_screen.dart';
import 'screens/period_calendar_screen.dart';
import 'screens/period_feeling_screen.dart';
import 'screens/premium_congrats_screen.dart';
import 'screens/premium_intro_screen.dart';
import 'screens/privacy_consent_screen.dart';
import 'screens/ratings_screen.dart';
import 'screens/register_account_screen.dart';
import 'screens/sex_life_stat_screen.dart';
import 'screens/sex_program_offer_screen.dart';
import 'screens/sleep_hours_screen.dart';
import 'screens/sleep_intro_screen.dart';
import 'screens/sleep_score_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/symptoms_screen.dart';
import 'screens/take_control_screen.dart';
import 'screens/trial_reminder_screen.dart';
import 'screens/welcome_partners_screen.dart';
import 'screens/well_being_journey_screen.dart';
import 'screens/worlds_number_one_screen.dart';
import 'theme/flo_theme.dart';
import 'widgets/goal_badge_icons.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const FloApp());
}

/// Root widget for the Flo period, cycle & pregnancy tracking onboarding flow.
class FloApp extends StatelessWidget {
  const FloApp({
    super.key,
    this.autoAdvanceIntro = true,
  });

  /// Automatically advances the initial splash/intro sequence, greeting,
  /// cycle analysis, and final personalization ring like the real Flo app.
  final bool autoAdvanceIntro;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flo',
      debugShowCheckedModeBanner: false,
      theme: FloTheme.lightTheme,
      home: FloOnboardingFlow(autoAdvanceIntro: autoAdvanceIntro),
    );
  }
}

enum _OnboardingStep {
  splash,
  hello,
  obGyn,
  privacy,
  nameEntry,
  niceToMeetYou,
  partnerQuestion,
  birthYear,
  doctorQuote,
  goals,
  floriIntro1,
  floriIntro2,
  floriIntro3,
  mainReasons,
  floriImpacts,
  periodFeeling,
  cyclesTracked,
  ratings,
  wellBeingJourney,
  logPeriods,
  periodCalendar,
  follicularPhase,
  analyzingCycle,
  symptoms,
  floForPartners,
  heightPicker,
  sleepIntro,
  sleepHours,
  sleepScore,
  worldsNumberOne,
  comparison,
  commitPledge,
  choosePlan,
  premiumCongrats,
  giftOffer,
  oneTimeOffer,
  allSet,
  premiumIntro,
  trialReminder,
  partnerPairingCode,
  welcomePartners,
  sexProgramOffer,
  sexLifeStat,
  takeControl,
  registerAccount,
  homeDashboard,
  complete,
}

class FloOnboardingFlow extends StatefulWidget {
  const FloOnboardingFlow({
    super.key,
    this.autoAdvanceIntro = true,
  });

  final bool autoAdvanceIntro;

  @override
  State<FloOnboardingFlow> createState() => _FloOnboardingFlowState();
}

class _FloOnboardingFlowState extends State<FloOnboardingFlow> {
  _OnboardingStep _step = _OnboardingStep.splash;
  String _userName = 'PixlPin';
  int? _birthYear;
  Set<FloGoalType> _selectedGoals = {};
  Set<String> _selectedReasons = {};
  String? _periodFeeling;
  DateTime? _lastPeriodStart;
  Set<String> _selectedSymptoms = {};
  String? _height;
  String? _sleepHours;
  Timer? _autoTimer;

  @override
  void initState() {
    super.initState();
    _scheduleAutoAdvance();
  }

  @override
  void dispose() {
    _autoTimer?.cancel();
    super.dispose();
  }

  void _goTo(_OnboardingStep next) {
    _autoTimer?.cancel();
    if (!mounted) return;
    setState(() => _step = next);
    _scheduleAutoAdvance();
  }

  void _scheduleAutoAdvance() {
    if (!widget.autoAdvanceIntro) return;

    Duration? delay;
    _OnboardingStep? target;

    switch (_step) {
      case _OnboardingStep.splash:
        delay = const Duration(milliseconds: 1800);
        target = _OnboardingStep.hello;
      case _OnboardingStep.hello:
        delay = const Duration(milliseconds: 1500);
        target = _OnboardingStep.obGyn;
      case _OnboardingStep.obGyn:
        delay = const Duration(milliseconds: 2200);
        target = _OnboardingStep.privacy;
      case _OnboardingStep.niceToMeetYou:
        delay = const Duration(milliseconds: 1600);
        target = _OnboardingStep.partnerQuestion;
      case _OnboardingStep.analyzingCycle:
        delay = const Duration(milliseconds: 2100);
        target = _OnboardingStep.symptoms;
      default:
        return;
    }

    _autoTimer = Timer(delay, () => _goTo(target!));
  }

  void _restart() {
    _userName = 'PixlPin';
    _birthYear = null;
    _selectedGoals = {};
    _selectedReasons = {};
    _periodFeeling = null;
    _lastPeriodStart = null;
    _selectedSymptoms = {};
    _height = null;
    _sleepHours = null;
    _goTo(_OnboardingStep.splash);
  }

  @override
  Widget build(BuildContext context) {
    final Widget screen;
    switch (_step) {
      case _OnboardingStep.splash:
        screen = FloSplashScreen(
          key: const ValueKey('step-splash'),
          onTapNext: () => _goTo(_OnboardingStep.hello),
        );
      case _OnboardingStep.hello:
        screen = HelloIntroScreen(
          key: const ValueKey('step-hello'),
          onTapNext: () => _goTo(_OnboardingStep.obGyn),
        );
      case _OnboardingStep.obGyn:
        screen = ObGynIntroScreen(
          key: const ValueKey('step-obgyn'),
          onTapNext: () => _goTo(_OnboardingStep.privacy),
        );
      case _OnboardingStep.privacy:
        screen = PrivacyConsentScreen(
          key: const ValueKey('step-privacy'),
          onNext: () => _goTo(_OnboardingStep.nameEntry),
        );
      case _OnboardingStep.nameEntry:
        screen = NameEntryScreen(
          key: const ValueKey('step-name'),
          onBack: () => _goTo(_OnboardingStep.privacy),
          onContinue: (name) {
            _userName = name;
            _goTo(_OnboardingStep.niceToMeetYou);
          },
          onSkip: () {
            _userName = 'friend';
            _goTo(_OnboardingStep.niceToMeetYou);
          },
        );
      case _OnboardingStep.niceToMeetYou:
        screen = NiceToMeetYouScreen(
          key: const ValueKey('step-nice'),
          userName: _userName,
          onTapNext: () => _goTo(_OnboardingStep.partnerQuestion),
        );
      case _OnboardingStep.partnerQuestion:
        screen = PartnerQuestionScreen(
          key: const ValueKey('step-partner'),
          onSelectSelf: () => _goTo(_OnboardingStep.birthYear),
          onPartnerCodeSubmitted: (_) => _goTo(_OnboardingStep.birthYear),
        );
      case _OnboardingStep.birthYear:
        screen = BirthYearScreen(
          key: const ValueKey('step-birth-year'),
          onBack: () => _goTo(_OnboardingStep.partnerQuestion),
          onNext: (year) {
            _birthYear = year;
            _goTo(_OnboardingStep.doctorQuote);
          },
        );
      case _OnboardingStep.doctorQuote:
        screen = DoctorQuoteScreen(
          key: const ValueKey('step-doctor'),
          onBack: () => _goTo(_OnboardingStep.birthYear),
          onNext: () => _goTo(_OnboardingStep.goals),
        );
      case _OnboardingStep.goals:
        screen = GoalsSelectionScreen(
          key: const ValueKey('step-goals'),
          onNext: (goals) {
            _selectedGoals = goals;
            _goTo(_OnboardingStep.floriIntro1);
          },
          onLoginTap: () => _goTo(_OnboardingStep.complete),
        );
      case _OnboardingStep.floriIntro1:
        screen = FloriIntroScreen(
          key: const ValueKey('step-flori-1'),
          stepIndex: 0,
          onNext: () => _goTo(_OnboardingStep.floriIntro2),
        );
      case _OnboardingStep.floriIntro2:
        screen = FloriIntroScreen(
          key: const ValueKey('step-flori-2'),
          stepIndex: 1,
          onNext: () => _goTo(_OnboardingStep.floriIntro3),
        );
      case _OnboardingStep.floriIntro3:
        screen = FloriIntroScreen(
          key: const ValueKey('step-flori-3'),
          stepIndex: 2,
          onNext: () => _goTo(_OnboardingStep.mainReasons),
        );
      case _OnboardingStep.mainReasons:
        screen = MainReasonsScreen(
          key: const ValueKey('step-reasons'),
          onNext: (reasons) {
            _selectedReasons = reasons;
            _goTo(_OnboardingStep.floriImpacts);
          },
          onSkip: () => _goTo(_OnboardingStep.floriImpacts),
        );
      case _OnboardingStep.floriImpacts:
        screen = FloriImpactsScreen(
          key: const ValueKey('step-impacts'),
          onBack: () => _goTo(_OnboardingStep.mainReasons),
          onNext: () => _goTo(_OnboardingStep.periodFeeling),
        );
      case _OnboardingStep.periodFeeling:
        screen = PeriodFeelingScreen(
          key: const ValueKey('step-feeling'),
          userName: _userName,
          onNext: (feeling) {
            _periodFeeling = feeling;
            _goTo(_OnboardingStep.cyclesTracked);
          },
          onSkip: () => _goTo(_OnboardingStep.cyclesTracked),
        );
      case _OnboardingStep.cyclesTracked:
        screen = CyclesTrackedScreen(
          key: const ValueKey('step-cycles'),
          onBack: () => _goTo(_OnboardingStep.periodFeeling),
          onNext: () => _goTo(_OnboardingStep.ratings),
        );
      case _OnboardingStep.ratings:
        screen = RatingsScreen(
          key: const ValueKey('step-ratings'),
          onNext: () => _goTo(_OnboardingStep.wellBeingJourney),
        );
      case _OnboardingStep.wellBeingJourney:
        screen = WellBeingJourneyScreen(
          key: const ValueKey('step-journey'),
          onNext: () => _goTo(_OnboardingStep.logPeriods),
        );
      case _OnboardingStep.logPeriods:
        screen = LogPeriodsScreen(
          key: const ValueKey('step-log-periods'),
          onBack: () => _goTo(_OnboardingStep.wellBeingJourney),
          onLogPastPeriods: () => _goTo(_OnboardingStep.periodCalendar),
          onImportAppleHealth: () => _goTo(_OnboardingStep.follicularPhase),
        );
      case _OnboardingStep.periodCalendar:
        screen = PeriodCalendarScreen(
          key: const ValueKey('step-calendar'),
          onBack: () => _goTo(_OnboardingStep.logPeriods),
          onConfirm: (start) {
            _lastPeriodStart = start;
            _goTo(_OnboardingStep.follicularPhase);
          },
          onSkip: () => _goTo(_OnboardingStep.follicularPhase),
        );
      case _OnboardingStep.follicularPhase:
        screen = FollicularPhaseScreen(
          key: const ValueKey('step-follicular'),
          userName: _userName,
          onNext: () => _goTo(_OnboardingStep.analyzingCycle),
        );
      case _OnboardingStep.analyzingCycle:
        screen = AnalyzingCycleScreen(
          key: const ValueKey('step-analyzing'),
          onBack: () => _goTo(_OnboardingStep.follicularPhase),
          onTapNext: () => _goTo(_OnboardingStep.symptoms),
        );
      case _OnboardingStep.symptoms:
        screen = SymptomsScreen(
          key: const ValueKey('step-symptoms'),
          userName: _userName,
          onApply: (symptoms) {
            _selectedSymptoms = symptoms;
            _goTo(_OnboardingStep.floForPartners);
          },
          onSkip: () => _goTo(_OnboardingStep.floForPartners),
        );
      case _OnboardingStep.floForPartners:
        screen = FloForPartnersScreen(
          key: const ValueKey('step-partners'),
          onInvite: () => _goTo(_OnboardingStep.heightPicker),
          onDecline: () => _goTo(_OnboardingStep.heightPicker),
        );
      case _OnboardingStep.heightPicker:
        screen = HeightPickerScreen(
          key: const ValueKey('step-height'),
          onNext: (h) {
            _height = h;
            _goTo(_OnboardingStep.sleepIntro);
          },
          onSkip: () => _goTo(_OnboardingStep.sleepIntro),
        );
      case _OnboardingStep.sleepIntro:
        screen = SleepIntroScreen(
          key: const ValueKey('step-sleep-intro'),
          onNext: () => _goTo(_OnboardingStep.sleepHours),
        );
      case _OnboardingStep.sleepHours:
        screen = SleepHoursScreen(
          key: const ValueKey('step-sleep-hours'),
          onBack: () => _goTo(_OnboardingStep.sleepIntro),
          onSelect: (hours) {
            _sleepHours = hours;
            _goTo(_OnboardingStep.sleepScore);
          },
        );
      case _OnboardingStep.sleepScore:
        screen = SleepScoreScreen(
          key: const ValueKey('step-sleep-score'),
          userName: _userName,
          onNext: () => _goTo(_OnboardingStep.worldsNumberOne),
        );
      case _OnboardingStep.worldsNumberOne:
        screen = WorldsNumberOneScreen(
          key: const ValueKey('step-number-one'),
          autoAdvance: widget.autoAdvanceIntro,
          onComplete: () => _goTo(_OnboardingStep.comparison),
        );
      case _OnboardingStep.comparison:
        screen = FloComparisonScreen(
          key: const ValueKey('step-comparison'),
          onNext: () => _goTo(_OnboardingStep.commitPledge),
        );
      case _OnboardingStep.commitPledge:
        screen = CommitPledgeScreen(
          key: const ValueKey('step-commit'),
          userName: _userName,
          onCommitted: () => _goTo(_OnboardingStep.choosePlan),
        );
      case _OnboardingStep.choosePlan:
        screen = ChoosePlanScreen(
          key: const ValueKey('step-choose-plan'),
          onContinue: () => _goTo(_OnboardingStep.premiumCongrats),
          onLimitedAccess: () => _goTo(_OnboardingStep.giftOffer),
        );
      case _OnboardingStep.premiumCongrats:
        screen = PremiumCongratsScreen(
          key: const ValueKey('step-premium-congrats'),
          onNext: () => _goTo(_OnboardingStep.giftOffer),
        );
      case _OnboardingStep.giftOffer:
        screen = GiftOfferScreen(
          key: const ValueKey('step-gift-offer'),
          onOpen: () => _goTo(_OnboardingStep.oneTimeOffer),
          onClose: () => _goTo(_OnboardingStep.allSet),
        );
      case _OnboardingStep.oneTimeOffer:
        screen = OneTimeOfferScreen(
          key: const ValueKey('step-one-time-offer'),
          onStartTrial: () => _goTo(_OnboardingStep.allSet),
          onClose: () => _goTo(_OnboardingStep.allSet),
        );
      case _OnboardingStep.allSet:
        screen = AllSetScreen(
          key: const ValueKey('step-all-set'),
          userName: _userName,
          onNext: () => _goTo(_OnboardingStep.premiumIntro),
        );
      case _OnboardingStep.premiumIntro:
        screen = PremiumIntroScreen(
          key: const ValueKey('step-premium-intro'),
          onGetStarted: () => _goTo(_OnboardingStep.trialReminder),
        );
      case _OnboardingStep.trialReminder:
        screen = TrialReminderScreen(
          key: const ValueKey('step-trial-reminder'),
          onSetReminder: () => _goTo(_OnboardingStep.partnerPairingCode),
          onClose: () => _goTo(_OnboardingStep.partnerPairingCode),
        );
      case _OnboardingStep.partnerPairingCode:
        screen = PartnerPairingCodeScreen(
          key: const ValueKey('step-partner-code'),
          onSend: () => _goTo(_OnboardingStep.welcomePartners),
          onSkip: () => _goTo(_OnboardingStep.welcomePartners),
        );
      case _OnboardingStep.welcomePartners:
        screen = WelcomePartnersScreen(
          key: const ValueKey('step-welcome-partners'),
          onContinue: () => _goTo(_OnboardingStep.sexProgramOffer),
        );
      case _OnboardingStep.sexProgramOffer:
        screen = SexProgramOfferScreen(
          key: const ValueKey('step-sex-offer'),
          onContinue: () => _goTo(_OnboardingStep.sexLifeStat),
          onClose: () => _goTo(_OnboardingStep.sexLifeStat),
        );
      case _OnboardingStep.sexLifeStat:
        screen = SexLifeStatScreen(
          key: const ValueKey('step-sex-stat'),
          onContinue: () => _goTo(_OnboardingStep.takeControl),
          onClose: () => _goTo(_OnboardingStep.takeControl),
        );
      case _OnboardingStep.takeControl:
        screen = TakeControlScreen(
          key: const ValueKey('step-take-control'),
          onContinueWithEmail: () => _goTo(_OnboardingStep.registerAccount),
          onSocialAuth: () => _goTo(_OnboardingStep.homeDashboard),
          onClose: () => _goTo(_OnboardingStep.homeDashboard),
        );
      case _OnboardingStep.registerAccount:
        screen = RegisterAccountScreen(
          key: const ValueKey('step-register'),
          onRegistered: (_) => _goTo(_OnboardingStep.homeDashboard),
          onClose: () => _goTo(_OnboardingStep.homeDashboard),
        );
      case _OnboardingStep.homeDashboard:
        screen = HomeDashboardScreen(
          key: const ValueKey('step-home'),
          userName: _buildGreetingName(),
          onRestartOnboarding: _restart,
        );
      case _OnboardingStep.complete:
        screen = HelloIntroScreen(
          key: const ValueKey('step-welcome'),
          userName: _buildGreetingName(),
          onTapNext: _restart,
        );
    }

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeIn,
      child: screen,
    );
  }

  String _buildGreetingName() {
    final _ = (
      _birthYear,
      _selectedGoals.length,
      _selectedReasons.length,
      _periodFeeling,
      _lastPeriodStart,
      _selectedSymptoms.length,
      _height,
      _sleepHours,
    );
    return _userName;
  }
}
