import 'package:codenova/common_widgets/buttons.dart';
import 'package:codenova/common_widgets/gradient_title.dart';
import 'package:codenova/common_widgets/page_section.dart';
import 'package:codenova/common_widgets/two_columns.dart';
import 'package:codenova/models/student_model.dart';
import 'package:codenova/routes/app_navigator.dart';
import 'package:codenova/routes/routes_string.dart';
import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:codenova/utils/app_assets.dart';
import 'package:codenova/utils/responsive_helper.dart';
import 'package:flutter/material.dart';

/// Picture on the left, programs for students on the right.
/// It can be used on any page.
class StudentSection extends StatelessWidget {
  const StudentSection({super.key});

  @override
  Widget build(BuildContext context) {
    return PageSection(
      child: TwoColumns(
        isStacked: !ResponsiveHelper.isDesktop(context),
        left: const _Picture(),
        right: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              StudentData.label,
              style: TextStyles.bold.copyWith(color: AppColors.magenta),
            ),
            const SizedBox(height: 12),
            GradientTitle(
              title: StudentData.title,
              glowTitle: StudentData.titleGlow,
              style: TextStyles.h2(context),
            ),
            const SizedBox(height: 16),
            const Text(StudentData.lead, style: TextStyles.body),
            const SizedBox(height: 22),
            const _ProgramList(),
            const SizedBox(height: 26),
            AppButton(
              title: StudentData.button,
              icon: Icons.arrow_forward_rounded,
              onTap: () => AppNavigator.open(Routes.contactScreen),
            ),
          ],
        ),
      ),
    );
  }
}

/// The first program is highlighted. The highlight follows the mouse.
class _ProgramList extends StatefulWidget {
  const _ProgramList();

  @override
  State<_ProgramList> createState() => _ProgramListState();
}

class _ProgramListState extends State<_ProgramList> {
  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (int i = 0; i < StudentData.programs.length; i++)
          MouseRegion(
            onEnter: (_) => setState(() => _selected = i),
            child: _ProgramRow(
              program: StudentData.programs[i],
              isSelected: i == _selected,
            ),
          ),
      ],
    );
  }
}

class _ProgramRow extends StatelessWidget {
  final StudentProgramModel program;
  final bool isSelected;

  const _ProgramRow({required this.program, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.tint : AppColors.background,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              gradient: isSelected ? AppColors.beam : null,
              color: isSelected ? null : AppColors.chip,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(
              program.icon,
              size: 25,
              color: isSelected ? AppColors.white : AppColors.violet,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(program.title, style: TextStyles.h3.copyWith(fontSize: 19)),
                const SizedBox(height: 2),
                Text(
                  program.description,
                  style: TextStyles.body.copyWith(height: 1.5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Picture extends StatelessWidget {
  const _Picture();

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = BorderRadius.circular(26);

    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Space below, so the white box can come out of the picture.
        Padding(
          padding: const EdgeInsets.only(bottom: 24),
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: radius,
              boxShadow: const [
                BoxShadow(
                  color: Color(0x334A2BC0),
                  blurRadius: 50,
                  offset: Offset(0, 22),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: radius,
              child: AspectRatio(
                aspectRatio: 3 / 2,
                child: Image.asset(
                  '${AppAssets.imagePath}${StudentData.image}',
                  fit: BoxFit.cover,
                  filterQuality: FilterQuality.medium,
                  semanticLabel: 'A developer helping a student with code',
                ),
              ),
            ),
          ),
        ),
        const Positioned(right: 24, bottom: 0, child: _Badge()),
      ],
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x331B105C),
            blurRadius: 28,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.school_rounded,
            size: 26,
            color: AppColors.magenta,
          ),
          const SizedBox(width: 10),
          const Text(StudentData.badge, style: TextStyles.bold),
        ],
      ),
    );
  }
}