import 'package:material_ui/material_ui.dart';
import 'package:scamora/theme/theme.dart';

/// Keyboard-friendly Login screen for Scamora using the official dark theme.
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

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Signed in as $email'),
          backgroundColor: ScamoraColors.deepNavy,
          behavior: SnackBarBehavior.floating,
        ),
      );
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

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Register screen coming soon.'),
          backgroundColor: ScamoraColors.deepNavy,
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  InputDecoration _buildInputDecoration({
    required String label,
    required String hint,
    required IconData prefixIcon,
    Widget? suffixIcon,
  }) {
    final borderSide = BorderSide(
      color: ScamoraColors.electricBlue.withValues(alpha: 0.55),
      width: 1.2,
    );

    return InputDecoration(
      labelText: label,
      hintText: hint,
      labelStyle: const TextStyle(color: ScamoraColors.skyBlue),
      hintStyle: TextStyle(
        color: ScamoraColors.white.withValues(alpha: 0.4),
      ),
      filled: true,
      fillColor: ScamoraColors.deepNavy.withValues(alpha: 0.85),
      prefixIcon: Icon(prefixIcon, color: ScamoraColors.neonCyan),
      suffixIcon: suffixIcon,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: ScamoraSpacing.md,
        vertical: ScamoraSpacing.md,
      ),
      border: OutlineInputBorder(
        borderRadius: ScamoraRadius.button,
        borderSide: borderSide,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: ScamoraRadius.button,
        borderSide: borderSide,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: ScamoraRadius.button,
        borderSide: const BorderSide(
          color: ScamoraColors.neonCyan,
          width: 1.8,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: ScamoraRadius.button,
        borderSide: const BorderSide(
          color: ScamoraColors.dangerRed,
          width: 1.4,
        ),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: ScamoraRadius.button,
        borderSide: const BorderSide(
          color: ScamoraColors.dangerRed,
          width: 1.8,
        ),
      ),
      errorStyle: const TextStyle(color: ScamoraColors.dangerRed),
    );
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
                      TextFormField(
                        controller: _emailController,
                        focusNode: _emailFocusNode,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        autofillHints: const [AutofillHints.email],
                        style: const TextStyle(color: ScamoraColors.white),
                        decoration: _buildInputDecoration(
                          label: 'Email',
                          hint: 'you@example.com',
                          prefixIcon: Icons.email_outlined,
                        ),
                        onFieldSubmitted: (_) {
                          FocusScope.of(context).requestFocus(_passwordFocusNode);
                        },
                        validator: (value) {
                          final trimmed = value?.trim() ?? '';
                          if (trimmed.isEmpty) {
                            return 'Please enter your email';
                          }
                          final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
                          if (!emailRegex.hasMatch(trimmed)) {
                            return 'Please enter a valid email address';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: ScamoraSpacing.md),
                      TextFormField(
                        controller: _passwordController,
                        focusNode: _passwordFocusNode,
                        obscureText: _obscurePassword,
                        textInputAction: TextInputAction.done,
                        autofillHints: const [AutofillHints.password],
                        style: const TextStyle(color: ScamoraColors.white),
                        decoration: _buildInputDecoration(
                          label: 'Password',
                          hint: 'Enter your password',
                          prefixIcon: Icons.shield_outlined,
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
                        ),
                        onFieldSubmitted: (_) => _handleLogin(),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password';
                          }
                          if (value.length < 6) {
                            return 'Password must be at least 6 characters';
                          }
                          return null;
                        },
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
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: ScamoraRadius.button,
                          boxShadow: ScamoraShadows.glowEmerald,
                        ),
                        child: ElevatedButton(
                          onPressed: _handleLogin,
                          child: const Text('Login'),
                        ),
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
