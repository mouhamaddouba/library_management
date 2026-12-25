import 'package:library_management/util/ui/material.dart';
import '../../../util/motion/motion.dart';
import '../../../util/theme/app_palette.dart';

/// Text field in the app style: a floating label, a leading icon that
/// takes the accent colour while the field is focused, and an optional
/// eye toggle for passwords.
class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    required this.controller,
    required this.label,
    this.icon,
    this.validator,
    this.keyboardType,
    this.isPassword = false,
    this.textInputAction,
    this.onSubmitted,
    this.autofillHints,
    this.maxLines = 1,
  });

  final TextEditingController controller;
  final String label;
  final IconData? icon;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final bool isPassword;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onSubmitted;
  final Iterable<String>? autofillHints;
  final int maxLines;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  final FocusNode _focus = FocusNode();
  late bool _obscure = widget.isPassword;

  @override
  void initState() {
    super.initState();
    _focus.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final focused = _focus.hasFocus;
    return AnimatedContainer(
      duration: Motion.standard,
      curve: Motion.ease,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        boxShadow: focused
            ? [
                BoxShadow(
                  color: p.primary.withValues(alpha: 0.12),
                  blurRadius: 0,
                  spreadRadius: 4,
                ),
              ]
            : null,
      ),
      child: TextFormField(
        controller: widget.controller,
        focusNode: _focus,
        validator: widget.validator,
        keyboardType: widget.keyboardType,
        obscureText: _obscure,
        textInputAction: widget.textInputAction,
        onFieldSubmitted: widget.onSubmitted,
        autofillHints: widget.autofillHints,
        maxLines: widget.isPassword ? 1 : widget.maxLines,
        style: context.text.bodyLarge?.copyWith(height: 1.3),
        decoration: InputDecoration(
          labelText: widget.label,
          prefixIcon: widget.icon == null
              ? null
              : AnimatedSwitcher(
                  duration: Motion.standard,
                  child: Icon(
                    widget.icon,
                    key: ValueKey(focused),
                    color: focused ? p.primary : p.inkFaint,
                    size: 21,
                  ),
                ),
          suffixIcon: widget.isPassword
              ? IconButton(
                  onPressed: () => setState(() => _obscure = !_obscure),
                  icon: AnimatedSwitcher(
                    duration: Motion.standard,
                    transitionBuilder: (child, a) =>
                        ScaleTransition(scale: a, child: child),
                    child: Icon(
                      _obscure
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      key: ValueKey(_obscure),
                      size: 21,
                    ),
                  ),
                )
              : null,
        ),
      ),
    );
  }
}
