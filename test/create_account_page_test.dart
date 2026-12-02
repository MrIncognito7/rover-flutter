import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:rover/main.dart';
import 'package:rover/widgets/rover_brand.dart';

void main() {
  testWidgets('sign-in logo stays below a large top safe inset', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(400, 850);
    tester.view.viewPadding = const FakeViewPadding(top: 64);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetViewPadding);
    addTearDown(tester.view.resetViewInsets);

    await tester.pumpWidget(const MyApp());

    expect(
      tester.getRect(find.byType(RoverBrand)).top,
      greaterThanOrEqualTo(80),
    );
  });

  testWidgets('sign-in username field opens the keyboard', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(400, 850);
    tester.view.viewPadding = const FakeViewPadding(top: 28);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetViewPadding);
    addTearDown(tester.view.resetViewInsets);

    await tester.pumpWidget(const MyApp());
    final usernameField = find.byType(TextFormField).first;
    final passwordField = find.byType(TextFormField).at(1);
    final googleButton = find.ancestor(
      of: find.text('Continue with Google'),
      matching: find.byType(OutlinedButton),
    );
    final originalUsernameHeight = tester.getSize(usernameField).height;
    final originalPasswordHeight = tester.getSize(passwordField).height;
    final originalGoogleHeight = tester.getSize(googleButton).height;
    final credentialCard = find.byKey(
      const ValueKey('sign-in-credential-fields'),
    );
    final fullWidth = tester.getSize(credentialCard).width;
    final originalWelcomeTop = tester.getRect(find.text('Welcome back.')).top;
    await tester.tap(usernameField);
    await tester.pump();

    expect(tester.testTextInput.isVisible, isTrue);

    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.bySemanticsLabel('Rover logo'), findsNothing);
    expect(find.text('Continue with Google'), findsOneWidget);
    expect(find.text('Create an account'), findsOneWidget);
    expect(find.text('Forgot password?'), findsOneWidget);
    expect(
      find.text(
        'By continuing, you agree to our Terms of Service & Privacy Policy.',
      ),
      findsOneWidget,
    );
    expect(tester.getSize(credentialCard).width, fullWidth);
    expect(
      tester.getRect(usernameField).left - tester.getRect(credentialCard).left,
      21,
    );
    expect(tester.getSize(usernameField).height, originalUsernameHeight);
    expect(tester.getSize(passwordField).height, originalPasswordHeight);
    expect(tester.getSize(googleButton).height, originalGoogleHeight);
    final forgotPasswordButton = find.ancestor(
      of: find.text('Forgot password?'),
      matching: find.byType(TextButton),
    );
    final signInButton = find.ancestor(
      of: find.text('Sign in'),
      matching: find.byType(ElevatedButton),
    );
    expect(
      tester.getRect(signInButton).top -
          tester.getRect(forgotPasswordButton).bottom,
      greaterThanOrEqualTo(8),
    );
    expect(tester.testTextInput.isVisible, isTrue);
    final editableText = find.descendant(
      of: usernameField,
      matching: find.byType(EditableText),
    );
    expect(
      tester.widget<EditableText>(editableText).focusNode.hasFocus,
      isTrue,
    );

    tester.view.viewInsets = const FakeViewPadding();
    await tester.pump();

    expect(find.byType(RoverBrand), findsOneWidget);
    expect(tester.getSize(credentialCard).width, fullWidth);
    expect(tester.getRect(find.text('Welcome back.')).top, originalWelcomeTop);
  });

  testWidgets('sign-in fields adapt to a short keyboard viewport', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(400, 720);
    tester.view.viewPadding = const FakeViewPadding(top: 28);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetViewPadding);
    addTearDown(tester.view.resetViewInsets);

    await tester.pumpWidget(const MyApp());
    final usernameField = find.byType(TextFormField).first;
    final fullHeight = tester.getSize(usernameField).height;

    await tester.tap(usernameField);
    await tester.pump();
    tester.view.viewInsets = const FakeViewPadding(bottom: 360);
    await tester.pump();

    expect(tester.getSize(usernameField).height, fullHeight);
    final googleButton = find.ancestor(
      of: find.text('Continue with Google'),
      matching: find.byType(OutlinedButton),
    );
    expect(tester.getSize(googleButton).height, 52);
    expect(find.text('Sign in'), findsOneWidget);
    expect(find.text('Continue with Google'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('sign-in content stays below the notch while keyboard is open', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(400, 850);
    tester.view.viewPadding = const FakeViewPadding(top: 64);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetViewPadding);
    addTearDown(tester.view.resetViewInsets);

    await tester.pumpWidget(const MyApp());
    await tester.tap(find.byType(TextFormField).first);
    await tester.pump();
    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    await tester.pump();

    expect(find.text('Welcome back.'), findsOneWidget);
    expect(
      tester.getRect(find.text('Welcome back.')).top,
      greaterThanOrEqualTo(64),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('create account offers Google sign-up only', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    final createAccountButton = find.text('Create an account');
    await tester.ensureVisible(createAccountButton);
    await tester.tap(createAccountButton);
    await tester.pumpAndSettle();

    expect(find.text('Create your account'), findsNothing);
    expect(find.text('Sign up with Google'), findsOneWidget);
    expect(find.text('Username'), findsNothing);
    expect(find.text('Password'), findsNothing);
    expect(find.byTooltip('Back to sign in'), findsNothing);

    await tester.ensureVisible(find.text('Sign in'));
    await tester.tap(find.text('Sign in'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back.'), findsOneWidget);
  });
}
