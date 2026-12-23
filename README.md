# Flo Onboarding UI (Flutter)

A faithful Flutter implementation of the **complete Flo onboarding flow** across all **11 uploaded screenshots (44 screens & states)**, built with crisp `CustomPainter` vector illustrations and zero external image dependencies.

## Complete Screen Mapping

### Batch 1 — Splash, Intro, Privacy & Name
- [lib/screens/splash_screen.dart](lib/screens/splash_screen.dart) — Pink **Flo** splash with feather & cursive wordmark
- [lib/screens/hello_intro_screen.dart](lib/screens/hello_intro_screen.dart) — Floral **Hello,** intro & completion greeting
- [lib/screens/obgyn_intro_screen.dart](lib/screens/obgyn_intro_screen.dart) — Floral **#1 female OB-GYN-recommended** screen
- [lib/screens/privacy_consent_screen.dart](lib/screens/privacy_consent_screen.dart) — **Privacy first**, scrolled footnote & **Your body. Your data**
- [lib/screens/name_entry_screen.dart](lib/screens/name_entry_screen.dart) — Empty & filled (`PixlPin`) name entry screen

### Batch 2 — Greeting, Partner, Birth Year, Doctor, Goals & Flori
- [lib/screens/nice_to_meet_you_screen.dart](lib/screens/nice_to_meet_you_screen.dart) — **Nice to meet you, PixlPin!**
- [lib/screens/partner_question_screen.dart](lib/screens/partner_question_screen.dart) — **Are you using Flo for yourself?** + partner code sheet
- [lib/screens/birth_year_screen.dart](lib/screens/birth_year_screen.dart) — Vertical scroll wheel (`Select` & `1994` states)
- [lib/screens/doctor_quote_screen.dart](lib/screens/doctor_quote_screen.dart) — **Dr. Renita White** recommendation quote & portrait
- [lib/screens/goals_selection_screen.dart](lib/screens/goals_selection_screen.dart) — **What can we help you do?** 2×4 grid (unselected & selected)
- [lib/screens/flori_intro_screen.dart](lib/screens/flori_intro_screen.dart) — 3 **Flori** Well-Being Battery intro screens + **DEVELOPED WITH EXPERTS** badge
- [lib/screens/main_reasons_screen.dart](lib/screens/main_reasons_screen.dart) — Main reasons checklist (unselected & expanded pink card state)

### Batch 3 — Insights, Social Proof, Calendar & Hormone Chart
- [lib/screens/flori_impacts_screen.dart](lib/screens/flori_impacts_screen.dart) — Flori surrounded by **Cycle**, **Sleep**, **Symptoms**, **Activity** cards
- [lib/screens/period_feeling_screen.dart](lib/screens/period_feeling_screen.dart) — **How do you feel about your period?** emoji cards (unselected & pink stat card)
- [lib/screens/cycles_tracked_screen.dart](lib/screens/cycles_tracked_screen.dart) — **Flo's tracked over 2.2 billion cycles** showcase
- [lib/screens/ratings_screen.dart](lib/screens/ratings_screen.dart) — **Over 7 million 5-star ratings** with staggered reviews & laurel wreath
- [lib/screens/well_being_journey_screen.dart](lib/screens/well_being_journey_screen.dart) — **Find out your Well-Being Battery charge today** S-path journey
- [lib/screens/log_periods_screen.dart](lib/screens/log_periods_screen.dart) — **Works with Apple Health** & **Log past periods** screen
- [lib/screens/period_calendar_screen.dart](lib/screens/period_calendar_screen.dart) — Scrollable period calendar, `Back to Today` pill & 5-day selection **Confirm**
- [lib/screens/follicular_phase_screen.dart](lib/screens/follicular_phase_screen.dart) — **Follicular phase** Estrogen/Progesterone hormone curve chart

### Batch 4 — Analysis, Symptoms, Partners, Height, Sleep & Commit
- [lib/screens/analyzing_cycle_screen.dart](lib/screens/analyzing_cycle_screen.dart) — **Analyzing your cycle...** orbiting battery & **Flo Intelligence**
- [lib/screens/symptoms_screen.dart](lib/screens/symptoms_screen.dart) — **How do you feel today?** 3×2 symptom grid (unselected & selected)
- [lib/screens/flo_for_partners_screen.dart](lib/screens/flo_for_partners_screen.dart) — **Supercharge your sex lives with Flo for Partners**
- [lib/screens/height_picker_screen.dart](lib/screens/height_picker_screen.dart) — **How tall are you?** dual-column ft/in wheel picker with cm toggle
- [lib/screens/sleep_intro_screen.dart](lib/screens/sleep_intro_screen.dart) — Deep purple **Sleep** S-path intro with starry-cap **Flori**
- [lib/screens/sleep_hours_screen.dart](lib/screens/sleep_hours_screen.dart) — **How many hours of sleep do you usually get?**
- [lib/screens/sleep_score_screen.dart](lib/screens/sleep_score_screen.dart) — **Good / Sleep score** gauge with winking **Flori**
- [lib/screens/worlds_number_one_screen.dart](lib/screens/worlds_number_one_screen.dart) — **The world's #1 women's health app** trophy & progress ring
- [lib/screens/flo_comparison_screen.dart](lib/screens/flo_comparison_screen.dart) — **Without Flo** vs **With Flo** comparison cards
- [lib/screens/commit_pledge_screen.dart](lib/screens/commit_pledge_screen.dart) — Interactive **Tap and hold on the Flo logo to commit.** button

## How to Run

1. Install the [Flutter SDK](https://docs.flutter.dev/get-started/install) if not already on your `PATH`.
2. From this folder, generate the platform runner folders once:
   ```bash
   flutter create . --project-name flo_onboarding
   ```
3. Fetch packages, run tests, and launch:
   ```bash
   flutter pub get
   flutter test
   flutter run
   ```
