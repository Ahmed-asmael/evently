import 'package:flutter/material.dart';

class AppField extends StatefulWidget {
  final String hint;
  final IconData icon;
  final bool isPassword;
  final TextEditingController? controller;
  final String? Function(String?)? validator;

  const AppField({
    super.key,
    required this.hint,
    required this.icon,
    this.isPassword = false,
    this.controller,
    this.validator,
  });

  @override
  State<AppField> createState() => _AppFieldState();
}

class _AppFieldState extends State<AppField> {
  bool hidden = true;

  OutlineInputBorder border(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: color),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: widget.controller,
        validator: widget.validator,
        obscureText: widget.isPassword && hidden,
        decoration: InputDecoration(
          hintText: widget.hint,
          hintStyle: TextStyle(color: colors.onSurfaceVariant, fontSize: 14),
          prefixIcon: Icon(widget.icon, color: colors.onSurfaceVariant),
          suffixIcon: widget.isPassword
              ? IconButton(
            onPressed: () => setState(() => hidden = !hidden),
            icon: Icon(
              hidden
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
              color: colors.onSurfaceVariant,
            ),
          )
              : null,
          filled: true,
          fillColor: colors.surface,
          enabledBorder: border(colors.outline),
          focusedBorder: border(colors.primary),
          errorBorder: border(colors.error),
          focusedErrorBorder: border(colors.error),
        ),
      ),
    );
  }
}