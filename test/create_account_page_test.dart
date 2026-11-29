import 'package:flutter_test/flutter_test.dart';

import 'package:roverv1/main.dart';

void main() {
  testWidgets('create account offers Google sign-up only', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    final createAccountButton = find.text('Create an account');
    await tester.ensureVisible(createAccountButton);
    await tester.tap(createAccountButton);
    await tester.pumpAndSettle();

    expect(find.text('Create your account'), findsOneWidget);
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
