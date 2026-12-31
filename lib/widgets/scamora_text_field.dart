import 'package:material_ui/material_ui.dart';
import 'package:scamora/theme/theme.dart';

/// Shared styled text input field for Scamora authentication and forms.
class ScamoraTextField extends StatelessWidget {
  const ScamoraTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    required this.prefixIcon,
    this.focusNode,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.obscureText = false,
    this.suffixIcon,
    this.onFieldSubmitted,
    this.validator,
    this.textCapitalization = TextCapitalization.none,
  });

  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData prefixIcon;
  final FocusNode? focusNode;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final bool obscureText;
  final Widget? suffixIcon;
  final ValueChanged<String>? onFieldSubmitted;
  final FormFieldValidator<String>? validator;
  final TextCapitalization textCapitalization;

  @override
  Widget build(BuildContext context) {
    final borderSide = BorderSide(
      color: ScamoraColors.electricBlue.withValues(alpha: 0.55),
      width: 1.2,
    );

    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      autofillHints: autofillHints,
      obscureText: obscureText,
      textCapitalization: textCapitalization,
      style: const TextStyle(color: ScamoraColors.white),
      onFieldSubmitted: onFieldSubmitted,
      validator: validator,
      decoration: InputDecoration(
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
      ),
    );
  }
}
