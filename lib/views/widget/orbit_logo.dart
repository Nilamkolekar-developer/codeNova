import 'dart:math' as math;

import 'package:codenova/logic/controller/pointer_controller.dart';
import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:codenova/utils/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// CodeNova logo with technologies and platforms moving around it in 3D.
class OrbitLogo extends StatefulWidget {
  final double size;

  const OrbitLogo({super.key, required this.size});

  @override
  State<OrbitLogo> createState() => _OrbitLogoState();
}

class _OrbitLogoState extends State<OrbitLogo>
    with SingleTickerProviderStateMixin {
  /// Tilt of the two orbits, in radians.
  static const double _tilt = 0.419;

  static const List<(String, Color)> _names = [
    ('React', Color(0xFF12A9DE)),
    ('Android', Color(0xFF2FAA4E)),
    ('Flutter', Color(0xFF2F7DF0)),
    ('Windows', Color(0xFF0A84D6)),
    ('Kotlin', Color(0xFF8A3DF0)),
    ('iOS', AppColors.indigo),
    ('React Native', Color(0xFF0B9BB8)),
    ('macOS', AppColors.magenta),
  ];

  late final AnimationController _animation;
  final PointerController _pointer = Get.find<PointerController>();
  Offset _view = Offset.zero;

  @override
  void initState() {
    super.initState();
    _animation = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 30),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _animation.stop();
    } else if (!_animation.isAnimating) {
      _animation.repeat();
    }
  }

  @override
  void dispose() {
    _animation.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double size = widget.size;

    return Semantics(
      image: true,
      label:
          'CodeNova logo with React, React Native, Flutter, Kotlin and five platforms around it',
      child: ExcludeSemantics(
        child: SizedBox(
          width: size,
          height: size,
          child: AnimatedBuilder(
            animation: _animation,
            child: Image.asset(
              AppAssets.logoMark,
              key: const ValueKey<String>('logo'),
              width: size * 0.66,
              height: size * 0.66,
              filterQuality: FilterQuality.medium,
            ),
            builder: (context, logo) {
              _view += (_pointer.position - _view) * 0.05;
              final List<Widget> behind = [];
              final List<Widget> front = [];

              for (int i = 0; i < _names.length; i++) {
                final int side = i.isOdd ? 1 : -1;
                final double start =
                    (i ~/ 2) * math.pi / 2 + (i.isOdd ? math.pi / 4 : 0);
                final double angle =
                    start + _animation.value * math.pi * 2 * side;
                final double depth = math.sin(angle);
                final Widget chip = _satellite(i, angle, depth, side);
                (depth > 0 ? front : behind).add(chip);
              }

              return Stack(
                alignment: Alignment.center,
                clipBehavior: Clip.none,
                children: [
                  Positioned.fill(
                    child: CustomPaint(painter: const _OrbitPainter(_tilt)),
                  ),
                  ...behind,
                  if (logo != null) logo,
                  ...front,
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _satellite(int index, double angle, double depth, int side) {
    final double radius = widget.size * 0.43;
    final double x = math.cos(angle) * radius;
    final double y = depth * radius * 0.349;
    final double tilt = _tilt * side;
    final (String name, Color color) = _names[index];

    return Transform.translate(
      key: ValueKey<String>(name),
      offset: Offset(
        x * math.cos(tilt) - y * math.sin(tilt) + _view.dx * 24,
        x * math.sin(tilt) + y * math.cos(tilt) + _view.dy * 24,
      ),
      child: Transform.scale(
        scale: 0.88 + depth * 0.16,
        child: Opacity(
          opacity: depth > 0 ? 1 : (1 + depth * 0.3),
          child: _Chip(name: name, color: color),
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String name;
  final Color color;

  const _Chip({required this.name, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: const [
          BoxShadow(
            color: Color(0x4D0D063D),
            blurRadius: 16,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            name,
            style: TextStyles.bold.copyWith(fontSize: 14),
          ),
        ],
      ),
    );
  }
}

class _OrbitPainter extends CustomPainter {
  final double tilt;

  const _OrbitPainter(this.tilt);

  @override
  void paint(Canvas canvas, Size size) {
    final Offset center = size.center(Offset.zero);
    final double glowRadius = size.width * 0.72;

    canvas.drawCircle(
      center,
      glowRadius,
      Paint()
        ..shader = const RadialGradient(
          stops: [0, 0.45, 0.78, 1],
          colors: [
            Color(0xE6190C5C),
            Color(0xA62A1290),
            Color(0x332A1290),
            Color(0x002A1290),
          ],
        ).createShader(Rect.fromCircle(center: center, radius: glowRadius)),
    );

    final Rect oval = Rect.fromCenter(
      center: Offset.zero,
      width: size.width * 0.86,
      height: size.width * 0.3,
    );
    final Paint line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..shader = const LinearGradient(
        colors: [AppColors.cyan, Color(0x59A9B4FF), Color(0xFFFF7AD0)],
      ).createShader(oval);

    for (final double angle in [tilt, -tilt]) {
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(angle);
      canvas.drawOval(oval, line);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_OrbitPainter oldDelegate) => oldDelegate.tilt != tilt;
}