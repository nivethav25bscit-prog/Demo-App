import 'package:material_ui/material_ui.dart';
import 'package:scamora/navigation/app_router.dart';
import 'package:scamora/services/auth_service.dart';
import 'package:scamora/theme/theme.dart';
import 'package:scamora/utils/validation.dart';
import 'package:scamora/widgets/scamora_button.dart';
import 'package:scamora/widgets/scamora_text_field.dart';

/// Keyboard-friendly Login screen for Scamora using shared components.
class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
    this.onLoginSubmit,
    this.onForgotPasswordPressed,
    this.onRegisterPressed,
  });

  final void Function(String email, String password, bool rememberMe)?
      onLoginSubmit;
  final VoidCallback? onForgotPasswordPressed;
  final VoidCallback? onRegisterPressed;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _emailFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();

  bool _obscurePassword = true;
  bool _rememberMe = false;
  String? _authError;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  void _handleLogin() {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (widget.onLoginSubmit != null) {
      widget.onLoginSubmit!(email, password, _rememberMe);
      return;
    }

    final result = ScamoraAuthService.instance.login(
      email: email,
      password: password,
    );

    if (!result.success) {
      setState(() {
        _authError = result.error;
      });
      return;
    }

    setState(() {
      _authError = null;
    });
    AppRouter.enterAppStack(context, userLabel: result.user?.name ?? email);
  }

  void _handleForgotPassword() {
    if (widget.onForgotPasswordPressed != null) {
      widget.onForgotPasswordPressed!();
      return;
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Password reset instructions will be sent to your email.'),
          backgroundColor: ScamoraColors.deepNavy,
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  void _handleRegister() {
    if (widget.onRegisterPressed != null) {
      widget.onRegisterPressed!();
      return;
    }

    AppRouter.replaceWithRegister(context);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: ScamoraColors.midnightBlack,
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Container(
          decoration: const BoxDecoration(
            gradient: RadialGradient(
              center: Alignment(0, -0.5),
              radius: 1.2,
              colors: [
                ScamoraColors.deepNavy,
                ScamoraColors.midnightBlack,
              ],
            ),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.symmetric(
                horizontal: ScamoraSpacing.lg,
                vertical: ScamoraSpacing.md,
              ),
              child: AutofillGroup(
                child: Form(
                  key: _formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (Navigator.of(context).canPop())
                        Align(
                          alignment: Alignment.centerLeft,
                          child: IconButton(
                            onPressed: () => Navigator.of(context).pop(),
                            icon: const Icon(
                              Icons.arrow_back_ios_new_rounded,
                              color: ScamoraColors.white,
                            ),
                            tooltip: 'Back',
                          ),
                        ),
                      const SizedBox(height: ScamoraSpacing.md),
                      Container(
                        width: 64,
                        height: 64,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: ScamoraColors.deepNavy,
                          border: Border.all(
                            color: ScamoraColors.neonCyan.withValues(alpha: 0.75),
                            width: 1.5,
                          ),
                          boxShadow: ScamoraShadows.glowCyan,
                        ),
                        child: const Icon(
                          Icons.lock_outline_rounded,
                          color: ScamoraColors.emeraldGreen,
                          size: 30,
                        ),
                      ),
                      const SizedBox(height: ScamoraSpacing.lg),
                      Text(
                        'Welcome Back',
                        style: textTheme.headlineMedium?.copyWith(
                          color: ScamoraColors.white,
                        ),
                      ),
                      const SizedBox(height: ScamoraSpacing.xs),
                      Text(
                        'Sign in to continue your Scamora legal awareness journey.',
                        style: textTheme.bodyMedium?.copyWith(
                          color: ScamoraColors.skyBlue,
                        ),
                      ),
                      const SizedBox(height: ScamoraSpacing.xl),
                      ScamoraTextField(
                        controller: _emailController,
                        focusNode: _emailFocusNode,
                        label: 'Email',
                        hint: 'you@example.com',
                        prefixIcon: Icons.email_outlined,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        autofillHints: const [AutofillHints.email],
                        onFieldSubmitted: (_) {
                          FocusScope.of(context).requestFocus(_passwordFocusNode);
                        },
                        validator: ScamoraValidation.validateEmail,
                      ),
                      const SizedBox(height: ScamoraSpacing.md),
                      ScamoraTextField(
                        controller: _passwordController,
                        focusNode: _passwordFocusNode,
                        label: 'Password',
                        hint: 'Enter your password',
                        prefixIcon: Icons.shield_outlined,
                        obscureText: _obscurePassword,
                        textInputAction: TextInputAction.done,
                        autofillHints: const [AutofillHints.password],
                        onFieldSubmitted: (_) => _handleLogin(),
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                          },
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            color: ScamoraColors.skyBlue,
                          ),
                          tooltip: _obscurePassword
                              ? 'Show password'
                              : 'Hide password',
                        ),
                        validator: ScamoraValidation.validatePassword,
                      ),
                      const SizedBox(height: ScamoraSpacing.sm),
                      Row(
                        children: [
                          InkWell(
                            borderRadius: BorderRadius.circular(ScamoraRadius.xs),
                            onTap: () {
                              setState(() {
                                _rememberMe = !_rememberMe;
                              });
                            },
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Checkbox(
                                  value: _rememberMe,
                                  onChanged: (checked) {
                                    setState(() {
                                      _rememberMe = checked ?? false;
                                    });
                                  },
                                  activeColor: ScamoraColors.emeraldGreen,
                                  checkColor: ScamoraColors.midnightBlack,
                                  side: const BorderSide(
                                    color: ScamoraColors.skyBlue,
                                    width: 1.5,
                                  ),
                                ),
                                Text(
                                  'Remember Me',
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: ScamoraColors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Spacer(),
                          TextButton(
                            onPressed: _handleForgotPassword,
                            style: TextButton.styleFrom(
                              foregroundColor: ScamoraColors.neonCyan,
                            ),
                            child: const Text('Forgot Password?'),
                          ),
                        ],
                      ),
                      const SizedBox(height: ScamoraSpacing.lg),
                      if (_authError != null) ...[
                        Container(
                          padding: const EdgeInsets.all(ScamoraSpacing.md),
                          decoration: BoxDecoration(
                            color: ScamoraColors.dangerRed.withValues(alpha: 0.14),
                            borderRadius: ScamoraRadius.button,
                            border: Border.all(color: ScamoraColors.dangerRed),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.error_outline_rounded,
                                color: ScamoraColors.dangerRed,
                              ),
                              const SizedBox(width: ScamoraSpacing.sm),
                              Expanded(
                                child: Text(
                                  _authError!,
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: ScamoraColors.dangerRed,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: ScamoraSpacing.md),
                      ],
                      ScamoraButton(
                        label: 'Login',
                        onPressed: _handleLogin,
                      ),
                      const SizedBox(height: ScamoraSpacing.lg),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Don't have an account? ",
                            style: textTheme.bodyMedium?.copyWith(
                              color: ScamoraColors.white.withValues(alpha: 0.75),
                            ),
                          ),
                          TextButton(
                            onPressed: _handleRegister,
                            style: TextButton.styleFrom(
                              foregroundColor: ScamoraColors.neonCyan,
                              padding: const EdgeInsets.symmetric(
                                horizontal: ScamoraSpacing.xs,
                              ),
                            ),
                            child: const Text(
                              'Register',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
