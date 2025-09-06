import 'package:flutter/material.dart';

class ElegantCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? elevation;
  final Color? shadowColor;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;
  final Border? border;
  final double? width;
  final double? height;
  final VoidCallback? onTap;
  final bool enableHoverEffect;

  const ElegantCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16.0),
    this.margin = const EdgeInsets.all(8.0),
    this.elevation = 2.0,
    this.shadowColor,
    this.backgroundColor,
    this.borderRadius = const BorderRadius.all(Radius.circular(12.0)),
    this.border,
    this.width,
    this.height,
    this.onTap,
    this.enableHoverEffect = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    Widget card = Container(
      width: width,
      height: height,
      margin: margin,
      decoration: BoxDecoration(
        color: backgroundColor ?? theme.cardColor,
        borderRadius: borderRadius,
        border: border,
        boxShadow: elevation != null && elevation! > 0
            ? [
                BoxShadow(
                  color: (shadowColor ?? Colors.black).withValues(alpha: 0.1),
                  spreadRadius: 0,
                  blurRadius: elevation! * 2,
                  offset: Offset(0, elevation! / 2),
                ),
              ]
            : null,
      ),
      child: Padding(
        padding: padding ?? EdgeInsets.zero,
        child: child,
      ),
    );

    if (onTap != null) {
      card = Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: borderRadius,
          hoverColor: enableHoverEffect 
              ? theme.primaryColor.withValues(alpha: 0.05)
              : Colors.transparent,
          splashColor: theme.primaryColor.withValues(alpha: 0.1),
          child: card,
        ),
      );
    }

    return card;
  }
}

// Usage Example:
// ElegantCard(
//   elevation: 4.0,
//   borderRadius: BorderRadius.circular(16.0),
//   onTap: () => print('Card tapped'),
//   child: Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Text('Title', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//       SizedBox(height: 8),
//       Text('This is a description text inside the elegant card.'),
//     ],
//   ),
// )