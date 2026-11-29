import 'package:flutter/material.dart';

import '../theme/rover_colors.dart';
import '../widgets/auth_background.dart';
import '../widgets/rover_brand.dart';

class CreateAccountPage extends StatelessWidget {
  const CreateAccountPage({super.key});

  void _showGoogleSignUpMessage(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Google sign-up is not connected yet.'),
        backgroundColor: RoverColors.surface,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: RoverColors.background,
      body: SafeArea(
        child: AuthBackground(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 440),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight - 52,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const RoverBrand(),
                          const SizedBox(height: 48),
                          const Text(
                            'A NEW ADVENTURE AWAITS',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: RoverColors.lavender,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.5,
                            ),
                          ),
                          const SizedBox(height: 14),
                          const Text(
                            'Create your account',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: RoverColors.cream,
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              letterSpacing: -0.5,
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Join Rover and find your next favorite place. '
                            'Create your account securely with Google.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: RoverColors.taupe,
                              fontSize: 14,
                              height: 1.6,
                            ),
                          ),
                          const SizedBox(height: 32),
                          Container(
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: RoverColors.card,
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(color: RoverColors.border),
                            ),
                            child: Column(
                              children: [
                                Container(
                                  width: 68,
                                  height: 68,
                                  decoration: BoxDecoration(
                                    color: RoverColors.lavender.withValues(
                                      alpha: 0.12,
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.travel_explore_rounded,
                                    color: RoverColors.lavender,
                                    size: 32,
                                  ),
                                ),
                                const SizedBox(height: 18),
                                const Text(
                                  'One tap. You’re in.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: RoverColors.cream,
                                    fontSize: 19,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  'Use your Google account to get started. '
                                  'No password to remember.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: RoverColors.taupe,
                                    fontSize: 13,
                                    height: 1.5,
                                  ),
                                ),
                                const SizedBox(height: 24),
                                SizedBox(
                                  width: double.infinity,
                                  height: 54,
                                  child: ElevatedButton(
                                    onPressed: () =>
                                        _showGoogleSignUpMessage(context),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: RoverColors.lavender,
                                      foregroundColor: Colors.black,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      textStyle: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    child: const Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          'G',
                                          style: TextStyle(
                                            fontSize: 21,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        SizedBox(width: 11),
                                        Flexible(
                                          child: Text(
                                            'Sign up with Google',
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),
                          Wrap(
                            alignment: WrapAlignment.center,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              const Text(
                                'Already have an account? ',
                                style: TextStyle(
                                  color: RoverColors.taupe,
                                  fontSize: 13,
                                ),
                              ),
                              TextButton(
                                onPressed: () => Navigator.of(context).pop(),
                                style: TextButton.styleFrom(
                                  foregroundColor: RoverColors.lavender,
                                  padding: EdgeInsets.zero,
                                  minimumSize: Size.zero,
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: const Text(
                                  'Sign in',
                                  style: TextStyle(fontWeight: FontWeight.w600),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          const Text(
                            'By continuing, you agree to our Terms of Service '
                            '& Privacy Policy.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: RoverColors.taupe,
                              fontSize: 11,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
