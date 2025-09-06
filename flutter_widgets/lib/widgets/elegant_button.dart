import 'package:flutter/material.dart';

enum ElegantButtonStyle { primary, secondary, outline, ghost, danger }

class ElegantButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final ElegantButtonStyle style;
  final Size? size;
  final EdgeInsetsGeometry? padding;
  final double? borderRadius;
  final IconData? icon;
  final bool iconRight;
  final bool isLoading;
  final Color? customColor;
  final TextStyle? textStyle;
  final double? elevation;

  const ElegantButton({
    super.key,
    required this.text,
    this.onPressed,
    this.style = ElegantButtonStyle.primary,
    this.size,
    this.padding,
    this.borderRadius = 8.0,
    this.icon,
    this.iconRight = false,
    this.isLoading = false,
    this.customColor,
    this.textStyle,
    this.elevation = 2.0,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDisabled = onPressed == null || isLoading;
    
    Color getBackgroundColor() {
      if (isDisabled) return Colors.grey.shade300;
      
      switch (style) {
        case ElegantButtonStyle.primary:
          return customColor ?? theme.primaryColor;
        case ElegantButtonStyle.secondary:
          return customColor ?? theme.colorScheme.secondary;
        case ElegantButtonStyle.outline:
        case ElegantButtonStyle.ghost:
          return Colors.transparent;
        case ElegantButtonStyle.danger:
          return customColor ?? Colors.red;
      }
    }

    Color getTextColor() {
      if (isDisabled) return Colors.grey.shade600;
      
      switch (style) {
        case ElegantButtonStyle.primary:
        case ElegantButtonStyle.secondary:
        case ElegantButtonStyle.danger:
          return Colors.white;
        case ElegantButtonStyle.outline:
          return customColor ?? theme.primaryColor;
        case ElegantButtonStyle.ghost:
          return customColor ?? theme.textTheme.bodyLarge?.color ?? Colors.black87;
      }
    }

    BorderSide getBorder() {
      if (style == ElegantButtonStyle.outline) {
        return BorderSide(
          color: isDisabled 
              ? Colors.grey.shade300 
              : (customColor ?? theme.primaryColor),
          width: 1.5,
        );
      }
      return BorderSide.none;
    }

    Widget buildContent() {
      if (isLoading) {
        return SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation<Color>(getTextColor()),
          ),
        );
      }

      List<Widget> children = [];
      
      if (icon != null && !iconRight) {
        children.add(Icon(icon, size: 18, color: getTextColor()));
        children.add(const SizedBox(width: 8));
      }
      
      children.add(
        Text(
          text,
          style: (textStyle ?? const TextStyle()).copyWith(
            color: getTextColor(),
            fontWeight: FontWeight.w600,
          ),
        ),
      );
      
      if (icon != null && iconRight) {
        children.add(const SizedBox(width: 8));
        children.add(Icon(icon, size: 18, color: getTextColor()));
      }

      return Row(
        mainAxisSize: MainAxisSize.min,
        children: children,
      );
    }

    return Material(
      elevation: style == ElegantButtonStyle.ghost ? 0 : (elevation ?? 2.0),
      borderRadius: BorderRadius.circular(borderRadius ?? 8.0),
      color: getBackgroundColor(),
      child: InkWell(
        onTap: isDisabled ? null : onPressed,
        borderRadius: BorderRadius.circular(borderRadius ?? 8.0),
        child: Container(
          width: size?.width,
          height: size?.height ?? 44,
          padding: padding ?? const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          decoration: BoxDecoration(
            border: Border.fromBorderSide(getBorder()),
            borderRadius: BorderRadius.circular(borderRadius ?? 8.0),
          ),
          child: Center(child: buildContent()),
        ),
      ),
    );
  }
}

// Usage Examples:
// ElegantButton(
//   text: 'Primary Button',
//   onPressed: () => print('Primary pressed'),
// )
//
// ElegantButton(
//   text: 'Secondary',
//   style: ElegantButtonStyle.secondary,
//   icon: Icons.star,
//   onPressed: () => print('Secondary pressed'),
// )
//
// ElegantButton(
//   text: 'Outline Button',
//   style: ElegantButtonStyle.outline,
//   customColor: Colors.blue,
//   onPressed: () => print('Outline pressed'),
// )