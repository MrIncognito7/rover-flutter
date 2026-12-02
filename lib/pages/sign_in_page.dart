import 'package:flutter/material.dart';

import '../theme/rover_colors.dart';
import '../widgets/auth_background.dart';
import '../widgets/rover_brand.dart';
import 'create_account_page.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final _formKey = GlobalKey<FormState>();
  final _usernameFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _usernameFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  void _showNotConnectedMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Sign-in is not connected yet.'),
        backgroundColor: RoverColors.surface,
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String hint,
    required IconData prefixIcon,
    Widget? suffixIcon,
    bool compact = false,
    double? fieldHeight,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.white),
      isDense: compact,
      constraints: BoxConstraints.tightFor(height: fieldHeight ?? 62),
      contentPadding: EdgeInsets.symmetric(
        horizontal: 12,
        vertical: compact ? 16 : 16,
      ),
      filled: true,
      fillColor: RoverColors.surface.withValues(alpha: 0.3),
      prefixIcon: Icon(prefixIcon, color: RoverColors.taupe, size: 20),
      prefixIconConstraints: compact
          ? const BoxConstraints(minWidth: 40, minHeight: 40)
          : null,
      suffixIcon: suffixIcon,
      suffixIconConstraints: compact
          ? const BoxConstraints(minWidth: 40, minHeight: 40)
          : null,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: RoverColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: RoverColors.lavender, width: 1.4),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: RoverColors.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: RoverColors.error),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final isKeyboardVisible = mediaQuery.viewInsets.bottom > 0;
    final isKeyboardMode = isKeyboardVisible;
    final formWidth =
        (mediaQuery.size.width < 440 ? mediaQuery.size.width : 440.0) - 48.0;

    return Scaffold(
      backgroundColor: RoverColors.background,
      body: SafeArea(
        top: false,
        child: AuthBackground(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final availableHeight = constraints.maxHeight;
              final isCompact = isKeyboardMode || availableHeight < 700;
              final showBrand = !isKeyboardMode && availableHeight >= 640;
              final keyboardHeadingSize = availableHeight < 400 ? 20.0 : 24.0;
              final keyboardHeadingGap = availableHeight < 400 ? 0.0 : 8.0;
              const fieldHeight = 62.0;

              return Center(
                child: Padding(
                  padding: EdgeInsets.only(top: mediaQuery.viewPadding.top),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 440),
                    child: Column(
                      children: [
                        if (showBrand)
                          Padding(
                            padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                            child: const RoverBrand(iconSize: 42),
                          ),
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.fromLTRB(
                              24,
                              isCompact ? 0 : 28,
                              24,
                              isCompact ? 0 : 24,
                            ),
                            child: Form(
                              key: _formKey,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Text(
                                    'Welcome back.',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: isKeyboardMode
                                          ? keyboardHeadingSize
                                          : isCompact
                                          ? 22
                                          : 32,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: -0.7,
                                    ),
                                  ),
                                  if (!isCompact) ...[
                                    const SizedBox(height: 7),
                                    const Text(
                                      'Sign in to pick up where your journey left off.',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        height: 1.5,
                                      ),
                                    ),
                                  ],
                                  SizedBox(
                                    height: isKeyboardMode
                                        ? keyboardHeadingGap
                                        : isCompact
                                        ? 10
                                        : 26,
                                  ),
                                  Padding(
                                    padding: EdgeInsets.zero,
                                    child: Container(
                                      key: const ValueKey(
                                        'sign-in-credential-fields',
                                      ),
                                      padding: const EdgeInsets.all(20),
                                      decoration: BoxDecoration(
                                        color: RoverColors.card.withValues(
                                          alpha: 0.4,
                                        ),
                                        borderRadius: BorderRadius.circular(24),
                                        border: Border.all(
                                          color: RoverColors.border.withValues(
                                            alpha: 0.4,
                                          ),
                                        ),
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.stretch,
                                        children: [
                                          const Text(
                                            'Username',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 13,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          SizedBox(height: isCompact ? 10 : 9),
                                          TextFormField(
                                            focusNode: _usernameFocusNode,
                                            keyboardType: TextInputType.text,
                                            textInputAction:
                                                TextInputAction.next,
                                            style: const TextStyle(
                                              color: Colors.white,
                                            ),
                                            decoration: _inputDecoration(
                                              hint: 'Enter your username',
                                              prefixIcon:
                                                  Icons.person_outline_rounded,
                                              compact: isCompact,
                                              fieldHeight: fieldHeight,
                                            ),
                                            validator: (value) {
                                              if (value == null ||
                                                  value.trim().isEmpty) {
                                                return 'Enter your username';
                                              }
                                              return null;
                                            },
                                          ),
                                          SizedBox(
                                            height: isKeyboardMode
                                                ? 0
                                                : isCompact
                                                ? 6
                                                : 19,
                                          ),
                                          const Text(
                                            'Password',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 13,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          SizedBox(height: isCompact ? 6 : 9),
                                          TextFormField(
                                            focusNode: _passwordFocusNode,
                                            obscureText: _obscurePassword,
                                            textInputAction:
                                                TextInputAction.done,
                                            style: const TextStyle(
                                              color: Colors.white,
                                            ),
                                            decoration: _inputDecoration(
                                              hint: 'Enter your password',
                                              prefixIcon:
                                                  Icons.lock_outline_rounded,
                                              compact: isCompact,
                                              fieldHeight: fieldHeight,
                                              suffixIcon: IconButton(
                                                onPressed: () {
                                                  setState(() {
                                                    _obscurePassword =
                                                        !_obscurePassword;
                                                  });
                                                },
                                                constraints: isCompact
                                                    ? const BoxConstraints.tightFor(
                                                        width: 40,
                                                        height: 40,
                                                      )
                                                    : null,
                                                color: Colors.white,
                                                icon: Icon(
                                                  _obscurePassword
                                                      ? Icons
                                                            .visibility_outlined
                                                      : Icons
                                                            .visibility_off_outlined,
                                                ),
                                                tooltip: _obscurePassword
                                                    ? 'Show password'
                                                    : 'Hide password',
                                              ),
                                            ),
                                            validator: (value) {
                                              if (value == null ||
                                                  value.isEmpty) {
                                                return 'Enter your password';
                                              }
                                              return null;
                                            },
                                            onFieldSubmitted: (_) => _submit(),
                                          ),
                                          Align(
                                            alignment: Alignment.centerRight,
                                            child: TextButton(
                                              onPressed:
                                                  _showNotConnectedMessage,
                                              style: TextButton.styleFrom(
                                                foregroundColor: Colors.white,
                                                padding: EdgeInsets.symmetric(
                                                  vertical: isCompact ? 0 : 12,
                                                ),
                                                minimumSize: Size(
                                                  0,
                                                  isCompact ? 30 : 48,
                                                ),
                                                tapTargetSize: isCompact
                                                    ? MaterialTapTargetSize
                                                          .shrinkWrap
                                                    : MaterialTapTargetSize
                                                          .padded,
                                              ),
                                              child: const Text(
                                                'Forgot password?',
                                              ),
                                            ),
                                          ),
                                          SizedBox(height: isCompact ? 8 : 0),
                                          SizedBox(
                                            height: isCompact ? 42 : 54,
                                            child: ElevatedButton(
                                              onPressed: _submit,
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor:
                                                    const Color.fromARGB(
                                                      51,
                                                      253,
                                                      252,
                                                      254,
                                                    ),
                                                foregroundColor: Colors.white,
                                                elevation: 0,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(16),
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
                                                  Text('Sign in'),
                                                  SizedBox(width: 9),
                                                  Icon(
                                                    Icons.arrow_forward_rounded,
                                                    size: 19,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Align(
                                      alignment: isKeyboardMode
                                          ? Alignment.bottomCenter
                                          : Alignment.topCenter,
                                      child: Padding(
                                        padding: EdgeInsets.only(
                                          bottom: isKeyboardMode ? 24 : 0,
                                        ),
                                        child: FittedBox(
                                          fit: BoxFit.scaleDown,
                                          alignment: Alignment.topCenter,
                                          child: SizedBox(
                                            width: formWidth,
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.stretch,
                                              children: [
                                                SizedBox(
                                                  height: isKeyboardMode
                                                      ? 0
                                                      : isCompact
                                                      ? 2
                                                      : 22,
                                                ),
                                                const Row(
                                                  children: [
                                                    Expanded(
                                                      child: Divider(
                                                        color:
                                                            RoverColors.border,
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                            horizontal: 14,
                                                          ),
                                                      child: Text(
                                                        'or continue with',
                                                        style: TextStyle(
                                                          color: Colors.white,
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ),
                                                    Expanded(
                                                      child: Divider(
                                                        color:
                                                            RoverColors.border,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(
                                                  height: isKeyboardMode
                                                      ? 0
                                                      : isCompact
                                                      ? 2
                                                      : 16,
                                                ),
                                                SizedBox(
                                                  height: 52,
                                                  child: OutlinedButton(
                                                    onPressed:
                                                        _showNotConnectedMessage,
                                                    style: OutlinedButton.styleFrom(
                                                      backgroundColor: Colors
                                                          .white
                                                          .withValues(
                                                            alpha: 0.7,
                                                          ),
                                                      foregroundColor:
                                                          Colors.black,
                                                      side: BorderSide.none,
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              16,
                                                            ),
                                                      ),
                                                    ),
                                                    child: const Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        Text(
                                                          'G',
                                                          style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 20,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                        SizedBox(width: 10),
                                                        Flexible(
                                                          child: Text(
                                                            'Continue with Google',
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            style: TextStyle(
                                                              fontSize: 14,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  height: isKeyboardMode
                                                      ? 16
                                                      : 18,
                                                ),
                                                Wrap(
                                                  alignment:
                                                      WrapAlignment.center,
                                                  crossAxisAlignment:
                                                      WrapCrossAlignment.center,
                                                  children: [
                                                    const Text(
                                                      'New to Rover? ',
                                                      style: TextStyle(
                                                        color: Colors.white,
                                                        fontSize: 13,
                                                      ),
                                                    ),
                                                    TextButton(
                                                      onPressed: () {
                                                        Navigator.of(
                                                          context,
                                                        ).push(
                                                          MaterialPageRoute<
                                                            void
                                                          >(
                                                            builder: (_) =>
                                                                const CreateAccountPage(),
                                                          ),
                                                        );
                                                      },
                                                      style: TextButton.styleFrom(
                                                        foregroundColor:
                                                            Colors.white,
                                                        padding:
                                                            EdgeInsets.zero,
                                                        minimumSize: Size.zero,
                                                        tapTargetSize:
                                                            MaterialTapTargetSize
                                                                .shrinkWrap,
                                                      ),
                                                      child: const Text(
                                                        'Create an account',
                                                        style: TextStyle(
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(
                                                  height: isKeyboardMode
                                                      ? 2
                                                      : isCompact
                                                      ? 4
                                                      : 18,
                                                ),
                                                Text(
                                                  'By continuing, you agree to our Terms of Service '
                                                  '& Privacy Policy.',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: isKeyboardMode
                                                        ? 9
                                                        : isCompact
                                                        ? 9
                                                        : 11,
                                                    height: isKeyboardMode
                                                        ? 1.2
                                                        : 1.5,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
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

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      _showNotConnectedMessage();
    }
  }
}
