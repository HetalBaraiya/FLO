import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flo_onboarding/main.dart';

void main() {
  testWidgets('Walks through the complete Flo onboarding flow end to end',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const FloApp(autoAdvanceIntro: false));

    // Splash -> Hello -> OB-GYN -> Privacy
    await tester.tap(find.byKey(const ValueKey('step-splash')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('step-hello')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('step-obgyn')));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Accept all'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    // Name -> Nice to meet you -> Partner question
    await tester.enterText(find.byType(TextField), 'PixlPin');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('step-nice')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Yes'));
    await tester.pumpAndSettle();

    // Birth year -> Doctor -> Goals -> Flori Intro
    await tester.drag(find.byType(ListWheelScrollView), const Offset(0, 120));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Track my period'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text("I'm ready"));
    await tester.pumpAndSettle();

    // Main reasons -> Impacts -> Period feeling
    await tester.tap(find.text('Knowing when my period is coming'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('I want to understand it better 🤔'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    // Cycles -> Ratings -> Journey -> Log periods -> Calendar -> Follicular
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Log past periods'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('14').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirm'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    // Analyzing -> Symptoms -> Partners -> Height
    expect(find.text('Analyzing your cycle...'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('step-analyzing')));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Fatigue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Apply the symptoms'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Flo for Partners'), findsOneWidget);
    await tester.tap(find.text('Invite my partner'));
    await tester.pumpAndSettle();

    expect(find.text('How tall are you?'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    // Sleep intro -> Sleep hours -> Sleep score
    expect(find.textContaining('look at your sleep'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('7–9 hours'));
    await tester.pumpAndSettle();

    expect(find.text('Sleep score'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    // World's #1 -> Comparison -> Hold to commit
    expect(find.text('Personalizing your experience ...'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('step-number-one')));
    await tester.pumpAndSettle();

    expect(find.text('When you Flo, you know'), findsOneWidget);
    await tester.tap(find.text("Let's do this!"));
    await tester.pumpAndSettle();

    expect(find.text('I, PixlPin, will use Flo to'), findsOneWidget);

    // Hold to commit -> Choose your plan -> Premium Congrats -> Gift -> Offer
    final commitCenter = tester.getCenter(find.byIcon(Icons.fingerprint_rounded));
    final gesture = await tester.startGesture(commitCenter);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1300));
    await gesture.up();
    await tester.pumpAndSettle();

    expect(find.text('Choose your plan'), findsOneWidget);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Flo Premium'), findsOneWidget);
    await tester.tap(find.text("Let's go"));
    await tester.pumpAndSettle();

    expect(find.text('A gift just for you'), findsOneWidget);
    await tester.tap(find.text('Open now'));
    await tester.pumpAndSettle();

    expect(find.text('One-time offer'), findsOneWidget);
    await tester.tap(find.text('Start 7-Day Free Trial'));
    await tester.pumpAndSettle();

    expect(find.textContaining("You're all set"), findsOneWidget);
    await tester.tap(find.text("Okay, let's go!"));
    await tester.pumpAndSettle();

    expect(find.text('Know your body better'), findsOneWidget);
    await tester.tap(find.text('Get started!'));
    await tester.pumpAndSettle();

    expect(find.text('Peace of mind: Check!'), findsOneWidget);
    await tester.tap(find.text('Set reminder'));
    await tester.pumpAndSettle();

    expect(find.text('ZRKMC6'), findsOneWidget);
    await tester.tap(find.text('Send pairing code'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Welcome to'), findsOneWidget);
    await tester.tap(find.text('Continue to my Flo'));
    await tester.pumpAndSettle();

    // Sex Program Offer -> 9M stat -> Take control -> Register account -> Home Dashboard
    expect(find.textContaining('Have great sex'), findsOneWidget);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Did you know?'), findsOneWidget);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Take control of your health'), findsOneWidget);
    await tester.tap(find.text('Continue with email'));
    await tester.pumpAndSettle();

    expect(find.text('Register an account'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'maya@flo.health');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'FloPass123');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    // Home Dashboard
    expect(find.text('Period in'), findsOneWidget);
    expect(find.text('My daily insights · Today'), findsOneWidget);
    await tester.tap(find.text('Symptoms'));
    await tester.pumpAndSettle();
    expect(find.text('You logged cramps'), findsOneWidget);
  });
}
