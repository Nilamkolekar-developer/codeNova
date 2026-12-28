import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:codenova/utils/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Strip of words that moves from right to left without stopping.
class MarqueeStrip extends StatefulWidget {
  final List<String> words;

  const MarqueeStrip({super.key, required this.words});

  @override
  State<MarqueeStrip> createState() => _MarqueeStripState();
}

class _MarqueeStripState extends State<MarqueeStrip>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animation;

  @override
  void initState() {
    super.initState();
    _animation = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 38),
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

  List<Widget> _items() {
    return [
      for (int i = 0; i < widget.words.length; i++) ...[
        Text(widget.words[i], style: TextStyles.logoStrip),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: SvgPicture.asset(
            AppAssets.star,
            width: 20,
            height: 20,
            colorFilter: ColorFilter.mode(
              i.isEven ? AppColors.violet : AppColors.magenta,
              BlendMode.srcIn,
            ),
          ),
        ),
      ],
    ];
  }

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Container(
        height: 72,
        width: double.infinity,
        clipBehavior: Clip.hardEdge,
        decoration: const BoxDecoration(
          color: AppColors.background,
          border: Border.symmetric(
            horizontal: BorderSide(color: AppColors.line),
          ),
        ),
        child: OverflowBox(
          alignment: Alignment.centerLeft,
          minWidth: 0,
          maxWidth: double.infinity,
          child: AnimatedBuilder(
            animation: _animation,
            // The words are added two times, so half of the width is one loop.
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [..._items(), ..._items()],
            ),
            builder: (context, child) => FractionalTranslation(
              translation: Offset(-0.5 * _animation.value, 0),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}