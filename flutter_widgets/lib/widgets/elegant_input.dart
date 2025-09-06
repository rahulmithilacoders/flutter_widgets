import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

enum InputStyle { outlined, filled, underlined }

class ElegantInput extends StatefulWidget {
  final String? label;
  final String? hint;
  final String? helperText;
  final String? errorText;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final void Function()? onTap;
  final VoidCallback? onEditingComplete;
  final TextInputType keyboardType;
  final bool obscureText;
  final bool enabled;
  final bool readOnly;
  final int? maxLines;
  final int? maxLength;
  final List<TextInputFormatter>? inputFormatters;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final InputStyle style;
  final EdgeInsetsGeometry? contentPadding;
  final double? borderRadius;
  final Color? fillColor;
  final Color? focusedBorderColor;
  final Color? errorBorderColor;
  final bool autoFocus;

  const ElegantInput({
    super.key,
    this.label,
    this.hint,
    this.helperText,
    this.errorText,
    this.controller,
    this.validator,
    this.onChanged,
    this.onTap,
    this.onEditingComplete,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.enabled = true,
    this.readOnly = false,
    this.maxLines = 1,
    this.maxLength,
    this.inputFormatters,
    this.prefixIcon,
    this.suffixIcon,
    this.style = InputStyle.outlined,
    this.contentPadding,
    this.borderRadius = 8.0,
    this.fillColor,
    this.focusedBorderColor,
    this.errorBorderColor,
    this.autoFocus = false,
  });

  @override
  State<ElegantInput> createState() => _ElegantInputState();
}

class _ElegantInputState extends State<ElegantInput> {
  late TextEditingController _controller;
  String? _errorText;
  bool _isFocused = false;
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _errorText = widget.errorText;
    
    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _validateInput(String value) {
    if (widget.validator != null) {
      setState(() {
        _errorText = widget.validator!(value);
      });
    }
  }

  InputBorder _getBorder({required bool isError, required bool isFocused}) {
    Color borderColor;
    double borderWidth = 1.0;

    if (isError) {
      borderColor = widget.errorBorderColor ?? Colors.red;
      borderWidth = 2.0;
    } else if (isFocused) {
      borderColor = widget.focusedBorderColor ?? Theme.of(context).primaryColor;
      borderWidth = 2.0;
    } else {
      borderColor = Colors.grey.shade400;
    }

    switch (widget.style) {
      case InputStyle.outlined:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius ?? 8.0),
          borderSide: BorderSide(color: borderColor, width: borderWidth),
        );
      case InputStyle.filled:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius ?? 8.0),
          borderSide: BorderSide.none,
        );
      case InputStyle.underlined:
        return UnderlineInputBorder(
          borderSide: BorderSide(color: borderColor, width: borderWidth),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasError = _errorText != null && _errorText!.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null) ...[
          Text(
            widget.label!,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: hasError 
                  ? (widget.errorBorderColor ?? Colors.red)
                  : theme.textTheme.bodyMedium?.color,
            ),
          ),
          const SizedBox(height: 8),
        ],
        TextFormField(
          controller: _controller,
          focusNode: _focusNode,
          autofocus: widget.autoFocus,
          keyboardType: widget.keyboardType,
          obscureText: widget.obscureText,
          enabled: widget.enabled,
          readOnly: widget.readOnly,
          maxLines: widget.maxLines,
          maxLength: widget.maxLength,
          inputFormatters: widget.inputFormatters,
          onChanged: (value) {
            _validateInput(value);
            widget.onChanged?.call(value);
          },
          onTap: widget.onTap,
          onEditingComplete: widget.onEditingComplete,
          decoration: InputDecoration(
            hintText: widget.hint,
            helperText: hasError ? null : widget.helperText,
            errorText: hasError ? _errorText : null,
            prefixIcon: widget.prefixIcon != null 
                ? Icon(widget.prefixIcon, color: _isFocused ? theme.primaryColor : Colors.grey)
                : null,
            suffixIcon: widget.suffixIcon,
            filled: widget.style == InputStyle.filled,
            fillColor: widget.style == InputStyle.filled 
                ? (widget.fillColor ?? Colors.grey.shade100)
                : null,
            contentPadding: widget.contentPadding ?? 
                const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            border: _getBorder(isError: false, isFocused: false),
            enabledBorder: _getBorder(isError: hasError, isFocused: false),
            focusedBorder: _getBorder(isError: hasError, isFocused: true),
            errorBorder: _getBorder(isError: true, isFocused: false),
            focusedErrorBorder: _getBorder(isError: true, isFocused: true),
            counterText: '',
          ),
        ),
      ],
    );
  }
}

// Usage Examples:
// ElegantInput(
//   label: 'Email',
//   hint: 'Enter your email',
//   prefixIcon: Icons.email,
//   keyboardType: TextInputType.emailAddress,
//   validator: (value) {
//     if (value?.isEmpty ?? true) return 'Email is required';
//     if (!value!.contains('@')) return 'Invalid email';
//     return null;
//   },
// )
//
// ElegantInput(
//   label: 'Password',
//   hint: 'Enter password',
//   obscureText: true,
//   prefixIcon: Icons.lock,
//   style: InputStyle.filled,
// )