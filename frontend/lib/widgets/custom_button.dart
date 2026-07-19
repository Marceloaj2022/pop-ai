import 'package:flutter/material.dart';

enum ButtonVariant { primary, secondary, outline, ghost }

class CustomButton extends StatelessWidget {
  final Widget child;
  final VoidCallback? onPressed;
  final ButtonVariant variant;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final bool fullWidth;
  final bool disabled;

  const CustomButton({
    Key? key,
    required this.child,
    this.onPressed,
    this.variant = ButtonVariant.primary,
    this.borderRadius = 12.0,
    this.padding = const EdgeInsets.symmetric(horizontal: 24.0, vertical: 14.0),
    this.fullWidth = false,
    this.disabled = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    Color getBgColor() {
      if (disabled) return Colors.grey.withOpacity(0.1);
      switch (variant) {
        case ButtonVariant.primary:
          return const Color(0xFF2563EB);
        case ButtonVariant.secondary:
          return isDark ? Colors.white.withOpacity(0.08) : Colors.black.withOpacity(0.05);
        case ButtonVariant.outline:
        case ButtonVariant.ghost:
          return Colors.transparent;
      }
    }

    Color? getBorderColor() {
      if (variant == ButtonVariant.outline) {
        return isDark ? Colors.white.withOpacity(0.2) : Colors.black.withOpacity(0.15);
      }
      return null;
    }

    Color getTextColor() {
      if (disabled) return Colors.grey.withOpacity(0.5);
      switch (variant) {
        case ButtonVariant.primary:
          return Colors.white;
        case ButtonVariant.secondary:
        case ButtonVariant.outline:
          return isDark ? Colors.white : Colors.black87;
        case ButtonVariant.ghost:
          return isDark ? Colors.white70 : Colors.black54;
      }
    }

    Widget button = Container(
      decoration: BoxDecoration(
        color: getBgColor(),
        borderRadius: BorderRadius.circular(borderRadius),
        border: getBorderColor() != null 
            ? Border.all(color: getBorderColor()!, width: 1.2) 
            : null,
        boxShadow: variant == ButtonVariant.primary && !disabled
            ? [
                BoxShadow(
                  color: const Color(0xFF2563EB).withOpacity(0.25),
                  blurRadius: 16.0,
                  offset: const Offset(0, 4),
                )
              ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: disabled ? null : onPressed,
          borderRadius: BorderRadius.circular(borderRadius),
          hoverColor: variant == ButtonVariant.primary
              ? const Color(0xFF3B82F6).withOpacity(0.1)
              : (isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05)),
          child: Padding(
            padding: padding,
            child: DefaultTextStyle(
              style: TextStyle(
                color: getTextColor(),
                fontWeight: FontWeight.w600,
                fontSize: 14.0,
              ),
              child: Center(
                widthFactor: fullWidth ? null : 1.0,
                child: child,
              ),
            ),
          ),
        ),
      ),
    );

    if (fullWidth) {
      return SizedBox(width: double.infinity, child: button);
    }
    return button;
  }
}
