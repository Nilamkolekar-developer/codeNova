import 'package:codenova/themes/app_colors.dart';
import 'package:flutter/material.dart';

/// White card with a soft violet shadow. On a computer it lifts up and
/// its edge lights up near the mouse.
class GlassCard extends StatefulWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final bool hasHover;

  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(28),
    this.radius = 22,
    this.hasHover = true,
  });

  @override
  State<GlassCard> createState() => _GlassCardState();
}

class _GlassCardState extends State<GlassCard> {
  final ValueNotifier<Offset?> _pointer = ValueNotifier<Offset?>(null);
  bool _isHovered = false;

  @override
  void dispose() {
    _pointer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = BorderRadius.circular(widget.radius);

    final Widget card = DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 40,
            offset: Offset(0, 16),
          ),
        ],
      ),
      child: CustomPaint(
        foregroundPainter: _EdgeLightPainter(_pointer, widget.radius),
        child: Container(
          clipBehavior: Clip.antiAlias,
          padding: widget.padding,
          decoration: BoxDecoration(
            borderRadius: radius,
            color: AppColors.background,
            border: Border.all(color: AppColors.line),
          ),
          child: widget.child,
        ),
      ),
    );

    if (!widget.hasHover) return card;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onHover: (event) => _pointer.value = event.localPosition,
      onExit: (_) {
        _pointer.value = null;
        setState(() => _isHovered = false);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        transform: Matrix4.translationValues(0, _isHovered ? -6 : 0, 0),
        child: card,
      ),
    );
  }
}

class _EdgeLightPainter extends CustomPainter {
  final ValueNotifier<Offset?> pointer;
  final double radius;

  _EdgeLightPainter(this.pointer, this.radius) : super(repaint: pointer);

  @override
  void paint(Canvas canvas, Size size) {
    final Offset? center = pointer.value;
    if (center == null) return;

    final Paint paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..shader = const RadialGradient(
        colors: [AppColors.magenta, AppColors.violet, Color(0x005B2BE0)],
        stops: [0, 0.45, 1],
      ).createShader(Rect.fromCircle(center: center, radius: 230));

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        (Offset.zero & size).deflate(0.8),
        Radius.circular(radius),
      ),
      paint,
    );
  }

  @override
  bool shouldRepaint(_EdgeLightPainter oldDelegate) =>
      oldDelegate.radius != radius || oldDelegate.pointer != pointer;
}