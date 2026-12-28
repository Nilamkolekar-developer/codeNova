import 'package:codenova/common_widgets/glass_card.dart';
import 'package:codenova/common_widgets/gradient_title.dart';
import 'package:codenova/common_widgets/page_section.dart';
import 'package:codenova/models/static_data.dart';
import 'package:codenova/models/tech_support_model.dart';
import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:codenova/utils/app_enums.dart';
import 'package:codenova/utils/responsive_helper.dart';
import 'package:codenova/utils/strings.dart';
import 'package:flutter/material.dart';

class TechTableSection extends StatelessWidget {
  const TechTableSection({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = ResponsiveHelper.isMobile(context);
    final double space = isMobile ? 14 : 18;

    Widget cell(Widget child, {bool isStart = false}) => Padding(
      padding: EdgeInsets.symmetric(vertical: space, horizontal: 2),
      child: Align(
        alignment: isStart ? Alignment.centerLeft : Alignment.center,
        heightFactor: 1,
        child: child,
      ),
    );

    final TextStyle heading = TextStyles.bold.copyWith(
      fontSize: isMobile ? 13 : 16,
    );

    return PageSection(
      style: SectionStyle.tint,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GradientTitle(
            title: Strings.tableTitle,
            glowTitle: Strings.tableTitleGlow,
            style: TextStyles.h2(context),
          ),
          const SizedBox(height: 40),
          GlassCard(
            hasHover: false,
            padding: EdgeInsets.fromLTRB(
              isMobile ? 12 : 34,
              14,
              isMobile ? 8 : 34,
              26,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Table(
                  columnWidths: {0: FlexColumnWidth(isMobile ? 1.35 : 2)},
                  defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                  border: const TableBorder(
                    horizontalInside: BorderSide(color: AppColors.line),
                  ),
                  children: [
                    TableRow(
                      children: [
                        const SizedBox.shrink(),
                        for (final platform in StaticData.platforms)
                          cell(
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(platform.name, style: heading),
                            ),
                          ),
                      ],
                    ),
                    for (final TechSupportModel row in StaticData.techSupport)
                      TableRow(
                        children: [
                          cell(Text(row.name, style: heading), isStart: true),
                          for (final SupportLevel level in row.support)
                            cell(_SupportDot(level: level, size: 24)),
                        ],
                      ),
                  ],
                ),
                const SizedBox(height: 18),
                const Wrap(
                  spacing: 28,
                  runSpacing: 10,
                  children: [
                    _Legend(
                      level: SupportLevel.usual,
                      title: Strings.usualChoice,
                    ),
                    _Legend(
                      level: SupportLevel.possible,
                      title: Strings.possible,
                    ),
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

class _SupportDot extends StatelessWidget {
  final SupportLevel level;
  final double size;

  const _SupportDot({required this.level, required this.size});

  @override
  Widget build(BuildContext context) {
    if (level == SupportLevel.none) {
      return Semantics(label: 'No', child: SizedBox(width: size, height: size));
    }
    final bool isUsual = level == SupportLevel.usual;

    return Semantics(
      label: isUsual ? Strings.usualChoice : Strings.possible,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: isUsual ? AppColors.beam : null,
          border: isUsual
              ? null
              : Border.all(color: AppColors.fieldBorder, width: 2),
        ),
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  final SupportLevel level;
  final String title;

  const _Legend({required this.level, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ExcludeSemantics(child: _SupportDot(level: level, size: 17)),
        const SizedBox(width: 10),
        Text(title, style: TextStyles.small.copyWith(color: AppColors.ink)),
      ],
    );
  }
}