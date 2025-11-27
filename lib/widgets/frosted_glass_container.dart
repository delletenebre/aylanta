import 'dart:ui';

import 'package:flutter/material.dart';

class FrostedGlassContainer extends StatelessWidget {
  final double? width;
  final double? height;
  final AlignmentGeometry? alignment;
  final BoxDecoration? decoration;
  final Clip clipBehavior;
  final Widget child;
  final double borderRadius;
  final Color? borderColor;
  final EdgeInsetsGeometry padding;
  final Color? color;
  final Color? shadowColor;
  final double shadowRadius;
  final Offset shadowOffset;
  final double blur;

  const FrostedGlassContainer({
    super.key,
    this.width,
    this.height,
    this.alignment,
    this.decoration,
    this.clipBehavior = Clip.antiAlias,
    required this.child,
    this.borderRadius = 12.0,
    this.borderColor,
    this.padding = const EdgeInsets.all(12.0),
    this.color,
    this.shadowColor,
    this.shadowRadius = 0.0,
    this.shadowOffset = Offset.zero,
    this.blur = 8.0,
  });

  @override
  Widget build(context) {
    final theme = Theme.of(context);

    final outDecoration = BoxDecoration(
      borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
      boxShadow: shadowRadius > 0.0
          ? [
              BoxShadow(
                offset: Offset(0.0, shadowRadius),
                blurRadius: shadowRadius * 3,
                spreadRadius: -shadowRadius,
                blurStyle: BlurStyle.outer,
                color: shadowColor ?? theme.colorScheme.shadow,
              ),
              BoxShadow(
                offset: Offset(0.0, shadowRadius * 2),
                blurRadius: shadowRadius * 3,
                spreadRadius: -shadowRadius * 2,
                blurStyle: BlurStyle.outer,
                color: shadowColor ?? theme.colorScheme.shadow,
              ),
            ]
          : null,
    );

    return DecoratedBox(
      decoration: outDecoration,
      child: ClipPath(
        clipper: _DecorationClipper(decoration: outDecoration),
        clipBehavior: clipBehavior,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: width,
            height: height,
            alignment: alignment,
            padding: padding,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
              border: borderColor == null
                  ? null
                  : Border.all(width: 1.0, color: borderColor!),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// A clipper that uses [Decoration.getClipPath] to clip.
class _DecorationClipper extends CustomClipper<Path> {
  _DecorationClipper({TextDirection? textDirection, required this.decoration})
    : textDirection = textDirection ?? TextDirection.ltr;

  final TextDirection textDirection;
  final Decoration decoration;

  @override
  Path getClip(Size size) {
    return decoration.getClipPath(Offset.zero & size, textDirection);
  }

  @override
  bool shouldReclip(_DecorationClipper oldClipper) {
    return oldClipper.decoration != decoration ||
        oldClipper.textDirection != textDirection;
  }
}
