import 'dart:ui';
import 'package:flutter/material.dart';

class GlassCard extends StatefulWidget {
  final Widget children;
  final VoidCallback? onClick;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final Color? borderColor;
  final Color? bgColor;
  final double blur;

  const GlassCard({
    Key? key,
    required this.children,
    this.onClick,
    this.borderRadius = 16.0,
    this.padding = const EdgeInsets.all(24.0),
    this.borderColor,
    this.bgColor,
    this.blur = 15.0,
  }) : super(key: key);

  @override
  State<GlassCard> createState() => _GlassCardState();
}

class _GlassCardState extends State<GlassCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    final defaultBgColor = isDark 
        ? Colors.white.withOpacity(0.03) 
        : Colors.black.withOpacity(0.015);
    final defaultBorderColor = isDark 
        ? Colors.white.withOpacity(0.07) 
        : Colors.black.withOpacity(0.08);

    Widget cardContent = ClipRRect(
      borderRadius: BorderRadius.circular(widget.borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: widget.blur, sigmaY: widget.blur),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: widget.padding,
          decoration: BoxDecoration(
            color: widget.bgColor ?? (_isHovered 
                ? (isDark ? Colors.white.withOpacity(0.06) : Colors.black.withOpacity(0.03)) 
                : defaultBgColor),
            borderRadius: BorderRadius.circular(widget.borderRadius),
            border: Border.all(
              color: widget.borderColor ?? (_isHovered 
                  ? (isDark ? Colors.white.withOpacity(0.15) : Colors.black.withOpacity(0.18)) 
                  : defaultBorderColor),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: isDark 
                    ? Colors.black.withOpacity(0.3) 
                    : Colors.black.withOpacity(0.03),
                blurRadius: _isHovered ? 24.0 : 12.0,
                offset: const Offset(0, 8),
              ),
              if (_isHovered && isDark)
                BoxShadow(
                  color: const Color(0xFF2563EB).withOpacity(0.05),
                  blurRadius: 30,
                  spreadRadius: 2,
                )
            ],
          ),
          child: widget.children,
        ),
      ),
    );

    if (widget.onClick != null) {
      return MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: widget.onClick,
          child: cardContent,
        ),
      );
    }

    return cardContent;
  }
}
