import 'package:material_ui/material_ui.dart';
import 'package:scamora/navigation/app_router.dart';
import 'package:scamora/services/auth_service.dart';
import 'package:scamora/theme/theme.dart';
import 'package:scamora/utils/validation.dart';
import 'package:scamora/widgets/scamora_button.dart';
import 'package:scamora/widgets/scamora_text_field.dart';

/// Registration screen for Scamora reusing shared input and button widgets.
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({
    super.key,
    this.onRegisterSubmit,
    this.onLoginPressed,
  });

  final void Function(String name, String email, String password)?
      onRegisterSubmit;
  final VoidCallback? onLoginPressed;

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  final _nameFocusNode = FocusNode();
  final _emailFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();
  final _confirmPasswordFocusNode = FocusNode();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _acceptedTerms = false;
  bool _showTermsError = false;
  String? _authError;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _nameFocusNode.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    _confirmPasswordFocusNode.dispose();
    super.dispose();
  }

  void _handleRegister() {
    FocusScope.of(context).unfocus();
    final isFormValid = _formKey.currentState?.validate() ?? false;
    setState(() {
      _showTermsError = !_acceptedTerms;
    });

    if (!isFormValid || !_acceptedTerms) {
      return;
    }

    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (widget.onRegisterSubmit != null) {
      widget.onRegisterSubmit!(name, email, password);
      return;
    }

    final result = ScamoraAuthService.instance.register(
      name: name,
      email: email,
      password: password,
      confirmPassword: _confirmPasswordController.text,
      acceptedTerms: _acceptedTerms,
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
    AppRouter.enterAppStack(context, userLabel: result.user?.name ?? name);
  }

  void _handleLoginLink() {
    if (widget.onLoginPressed != null) {
      widget.onLoginPressed!();
      return;
    }

    AppRouter.replaceWithLogin(context);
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
                      const SizedBox(height: ScamoraSpacing.sm),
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
                          Icons.person_add_alt_1_outlined,
                          color: ScamoraColors.emeraldGreen,
                          size: 30,
                        ),
                      ),
                      const SizedBox(height: ScamoraSpacing.lg),
                      Text(
                        'Create Account',
                        style: textTheme.headlineMedium?.copyWith(
                          color: ScamoraColors.white,
                        ),
                      ),
                      const SizedBox(height: ScamoraSpacing.xs),
                      Text(
                        'Join Scamora to build your scam awareness and legal readiness.',
                        style: textTheme.bodyMedium?.copyWith(
                          color: ScamoraColors.skyBlue,
                        ),
                      ),
                      const SizedBox(height: ScamoraSpacing.lg),
                      ScamoraTextField(
                        controller: _nameController,
                        focusNode: _nameFocusNode,
                        label: 'Name',
                        hint: 'Enter your full name',
                        prefixIcon: Icons.person_outline_rounded,
                        keyboardType: TextInputType.name,
                        textCapitalization: TextCapitalization.words,
                        textInputAction: TextInputAction.next,
                        autofillHints: const [AutofillHints.name],
                        onFieldSubmitted: (_) {
                          FocusScope.of(context).requestFocus(_emailFocusNode);
                        },
                        validator: ScamoraValidation.validateName,
                      ),
                      const SizedBox(height: ScamoraSpacing.md),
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
                        hint: 'Create a password',
                        prefixIcon: Icons.shield_outlined,
                        obscureText: _obscurePassword,
                        textInputAction: TextInputAction.next,
                        autofillHints: const [AutofillHints.newPassword],
                        onFieldSubmitted: (_) {
                          FocusScope.of(context)
                              .requestFocus(_confirmPasswordFocusNode);
                        },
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
                      const SizedBox(height: ScamoraSpacing.md),
                      ScamoraTextField(
                        controller: _confirmPasswordController,
                        focusNode: _confirmPasswordFocusNode,
                        label: 'Confirm Password',
                        hint: 'Re-enter your password',
                        prefixIcon: Icons.verified_user_outlined,
                        obscureText: _obscureConfirmPassword,
                        textInputAction: TextInputAction.done,
                        autofillHints: const [AutofillHints.newPassword],
                        onFieldSubmitted: (_) => _handleRegister(),
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              _obscureConfirmPassword = !_obscureConfirmPassword;
                            });
                          },
                          icon: Icon(
                            _obscureConfirmPassword
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            color: ScamoraColors.skyBlue,
                          ),
                          tooltip: _obscureConfirmPassword
                              ? 'Show confirm password'
                              : 'Hide confirm password',
                        ),
                        validator: (value) =>
                            ScamoraValidation.validateConfirmPassword(
                          _passwordController.text,
                          value,
                        ),
                      ),
                      const SizedBox(height: ScamoraSpacing.sm),
                      InkWell(
                        borderRadius: BorderRadius.circular(ScamoraRadius.xs),
                        onTap: () {
                          setState(() {
                            _acceptedTerms = !_acceptedTerms;
                            if (_acceptedTerms) {
                              _showTermsError = false;
                            }
                          });
                        },
                        child: Row(
                          children: [
                            Checkbox(
                              value: _acceptedTerms,
                              onChanged: (checked) {
                                setState(() {
                                  _acceptedTerms = checked ?? false;
                                  if (_acceptedTerms) {
                                    _showTermsError = false;
                                  }
                                });
                              },
                              activeColor: ScamoraColors.emeraldGreen,
                              checkColor: ScamoraColors.midnightBlack,
                              side: BorderSide(
                                color: _showTermsError
                                    ? ScamoraColors.dangerRed
                                    : ScamoraColors.skyBlue,
                                width: 1.5,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                'I agree to the Terms and Conditions',
                                style: textTheme.bodyMedium?.copyWith(
                                  color: ScamoraColors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (_showTermsError)
                        Padding(
                          padding: const EdgeInsets.only(
                            left: ScamoraSpacing.md,
                            bottom: ScamoraSpacing.xs,
                          ),
                          child: Text(
                            'Please accept the Terms and Conditions to continue',
                            style: textTheme.labelMedium?.copyWith(
                              color: ScamoraColors.dangerRed,
                            ),
                          ),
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
                        label: 'Register',
                        onPressed: _handleRegister,
                      ),
                      const SizedBox(height: ScamoraSpacing.md),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Already have an account? ',
                            style: textTheme.bodyMedium?.copyWith(
                              color: ScamoraColors.white.withValues(alpha: 0.75),
                            ),
                          ),
                          TextButton(
                            onPressed: _handleLoginLink,
                            style: TextButton.styleFrom(
                              foregroundColor: ScamoraColors.neonCyan,
                              padding: const EdgeInsets.symmetric(
                                horizontal: ScamoraSpacing.xs,
                              ),
                            ),
                            child: const Text(
                              'Login',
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
