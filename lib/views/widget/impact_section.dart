import 'package:codenova/common_widgets/page_section.dart';
import 'package:codenova/common_widgets/responsive_grid.dart';
import 'package:codenova/models/impact_model.dart';
import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:codenova/utils/responsive_helper.dart';
import 'package:codenova/utils/sizes.dart';
import 'package:flutter/material.dart';

/// Violet to pink band with big numbers. The numbers count up from zero
/// when the visitor scrolls to them.
class ImpactSection extends StatefulWidget {
  const ImpactSection({super.key});

  @override
  State<ImpactSection> createState() => _ImpactSectionState();
}

class _ImpactSectionState extends State<ImpactSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _count;
  ScrollPosition? _scroll;

  @override
  void initState() {
    super.initState();
    _count = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );
    // Large screens can show this section without any scrolling.
    WidgetsBinding.instance.addPostFrameCallback((_) => _startIfVisible());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _scroll?.removeListener(_startIfVisible);
    _scroll = Scrollable.maybeOf(context)?.position;

    if (MediaQuery.disableAnimationsOf(context)) {
      _count.value = 1;
    } else if (_count.value == 0) {
      _scroll?.addListener(_startIfVisible);
    }
  }

  void _startIfVisible() {
    if (!mounted || _count.isAnimating || _count.value > 0) return;
    final RenderObject? box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return;

    final double top = box.localToGlobal(Offset.zero).dy;
    if (top < MediaQuery.sizeOf(context).height * 0.75) {
      _scroll?.removeListener(_startIfVisible);
      _count.forward();
    }
  }

  @override
  void dispose() {
    _scroll?.removeListener(_startIfVisible);
    _count.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final int columns = ResponsiveHelper.value(
      context,
      mobile: 2,
      tablet: 4,
      desktop: 4,
    );

    return Container(
      clipBehavior: Clip.hardEdge,
      decoration: const BoxDecoration(gradient: AppColors.beam),
      child: Stack(
        children: [
          const Positioned(left: -90, top: -130, child: _Circle(size: 300)),
          const Positioned(right: 30, bottom: -150, child: _Circle(size: 330)),
          PageSection(
            style: SectionStyle.banner,
            child: Column(
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    ImpactData.title,
                    textAlign: TextAlign.center,
                    style: TextStyles.h2(
                      context,
                    ).copyWith(color: AppColors.white),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  ImpactData.lead,
                  textAlign: TextAlign.center,
                  style: TextStyles.lead.copyWith(color: AppColors.white),
                ),
                const SizedBox(height: 44),
                ResponsiveGrid(
                  rowSizes: [columns],
                  gap: 24,
                  children: [
                    for (final ImpactModel item in ImpactData.items)
                      _ImpactNumber(item: item, animation: _count),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ImpactNumber extends StatelessWidget {
  final ImpactModel item;
  final Animation<double> animation;

  const _ImpactNumber({required this.item, required this.animation});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '${item.number}${item.suffix} ${item.title}',
      child: ExcludeSemantics(
        child: Column(
          children: [
            AnimatedBuilder(
              animation: animation,
              builder: (context, child) {
                final double part = Curves.easeOutCubic.transform(
                  animation.value,
                );
                return FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    '${(item.number * part).round()}${item.suffix}',
                    style: TextStyles.h2(context).copyWith(
                      fontSize: Sizes.fluid(context, 44, 68),
                      height: 1.1,
                      color: AppColors.white,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 8),
            Text(
              item.title,
              textAlign: TextAlign.center,
              style: TextStyles.body.copyWith(
                height: 1.4,
                color: AppColors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Circle extends StatelessWidget {
  final double size;

  const _Circle({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: 0.1),
      ),
    );
  }
}