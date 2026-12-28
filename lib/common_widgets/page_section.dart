import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/utils/responsive_helper.dart';
import 'package:codenova/utils/sizes.dart';
import 'package:flutter/material.dart';

/// banner: see-through, so the starry gradient of the page shows behind it.
/// white and tint: light page colours.
enum SectionStyle { banner, white, tint }

/// One full width part of a page, with content in the centre.
class PageSection extends StatelessWidget {
  final Widget child;
  final SectionStyle style;
  final double? top;
  final double? bottom;

  const PageSection({
    super.key,
    required this.child,
    this.style = SectionStyle.white,
    this.top,
    this.bottom,
  });

  Color get _color {
    switch (style) {
      case SectionStyle.banner:
        return Colors.transparent;
      case SectionStyle.white:
        return AppColors.background;
      case SectionStyle.tint:
        return AppColors.tint;
    }
  }

  @override
  Widget build(BuildContext context) {
    final double space = Sizes.fluid(context, 50, 92);
    final double side = ResponsiveHelper.getResponsivePadding(context);

    return ColoredBox(
      color: _color,
      child: Padding(
        padding: EdgeInsets.fromLTRB(side, top ?? space, side, bottom ?? space),
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: Sizes.maxContentWidth),
            child: SizedBox(width: double.infinity, child: child),
          ),
        ),
      ),
    );
  }
}