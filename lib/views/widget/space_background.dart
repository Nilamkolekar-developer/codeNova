import 'dart:math' as math;

import 'package:codenova/logic/controller/pointer_controller.dart';
import 'package:codenova/themes/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Indigo to magenta gradient with stars. It shows behind the page banners. Stars twinkle and follow the mouse slowly.
class SpaceBackground extends StatefulWidget {
  const SpaceBackground({super.key});

  @override
  State<SpaceBackground> createState() => _SpaceBackgroundState();
}

class _SpaceBackgroundState extends State<SpaceBackground>
    with SingleTickerProviderStateMixin {
  static const int _seconds = 600;

  late final AnimationController _animation;
  final List<_Star> _stars = [];

  @override
  void initState() {
    super.initState();
    _animation = AnimationController(
      vsync: this,
      duration: const Duration(seconds: _seconds),
    );
    final math.Random random = math.Random(7);
    const List<Color> colors = [
      Colors.white,
      Color(0xFF8FEAFF),
      Color(0xFFC3A6FF),
    ];
    for (int i = 0; i < 150; i++) {
      _stars.add(
        _Star(
          x: random.nextDouble(),
          y: random.nextDouble(),
          depth: 0.25 + random.nextDouble() * 0.75,
          phase: random.nextDouble() * math.pi * 2,
          color: colors[random.nextInt(colors.length)],
        ),
      );
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Respect the "reduce motion" setting of the device.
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
    return RepaintBoundary(
      child: CustomPaint(
        size: Size.infinite,
        painter: _StarPainter(
          animation: _animation,
          stars: _stars,
          pointer: Get.find<PointerController>(),
          seconds: _seconds,
        ),
      ),
    );
  }
}

class _Star {
  final double x;
  final double y;
  final double depth;
  final double phase;
  final Color color;

  const _Star({
    required this.x,
    required this.y,
    required this.depth,
    required this.phase,
    required this.color,
  });
}

class _StarPainter extends CustomPainter {
  final Animation<double> animation;
  final List<_Star> stars;
  final PointerController pointer;
  final int seconds;

  Offset _view = Offset.zero;

  _StarPainter({
    required this.animation,
    required this.stars,
    required this.pointer,
    required this.seconds,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = AppColors.banner.createShader(Offset.zero & size),
    );

    final double time = animation.value * seconds;
    _view += (pointer.position - _view) * 0.05;

    final Paint paint = Paint();
    for (final _Star star in stars) {
      final double x =
          (star.x * size.width + time * 3 * star.depth - _view.dx * 70 * star.depth) %
          size.width;
      final double y =
          (star.y * size.height - _view.dy * 70 * star.depth) % size.height;
      final double light =
          0.35 + 0.55 * math.sin(time * 0.7 + star.phase).abs();
      paint.color = star.color.withValues(alpha: light);
      canvas.drawCircle(Offset(x, y), star.depth * 1.7, paint);
    }
  }

  @override
  bool shouldRepaint(_StarPainter oldDelegate) => true;
}