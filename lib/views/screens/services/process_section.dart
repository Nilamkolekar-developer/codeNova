import 'package:codenova/common_widgets/gradient_title.dart';
import 'package:codenova/common_widgets/page_section.dart';
import 'package:codenova/models/process_model.dart';
import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:codenova/utils/responsive_helper.dart';
import 'package:flutter/material.dart';

/// Numbered steps on a line. Cards come on the left and right one by one.
/// On a phone, the line is on the left and all cards are on the right.
class ProcessSection extends StatelessWidget {
  const ProcessSection({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = ResponsiveHelper.isMobile(context);
    const List<ProcessStepModel> steps = ProcessData.steps;

    return PageSection(
      style: SectionStyle.banner,
      child: Column(
        children: [
          Text(
            ProcessData.label,
            style: TextStyles.bold.copyWith(color: AppColors.cyan),
          ),
          const SizedBox(height: 10),
          GradientTitle(
            title: ProcessData.title,
            glowTitle: ProcessData.titleGlow,
            style: TextStyles.h2(context).copyWith(color: AppColors.white),
            isCentered: true,
            isOnDark: true,
          ),
          const SizedBox(height: 40),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 980),
            child: Column(
              children: [
                for (int i = 0; i < steps.length; i++)
                  _StepRow(
                    step: steps[i],
                    index: i,
                    total: steps.length,
                    isMobile: isMobile,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StepRow extends StatelessWidget {
  final ProcessStepModel step;
  final int index;
  final int total;
  final bool isMobile;

  const _StepRow({
    required this.step,
    required this.index,
    required this.total,
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    final bool isLeft = !isMobile && index.isEven;
    final Widget card = Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: _StepCard(step: step, isLeft: isLeft),
    );
    final Widget number = _NumberOnLine(
      index: index,
      total: total,
      width: isMobile ? 62 : 104,
    );

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (!isMobile) Expanded(child: isLeft ? card : const SizedBox()),
          number,
          Expanded(child: isLeft ? const SizedBox() : card),
        ],
      ),
    );
  }
}

/// Circle with the step number. The line goes to the steps above and below.
class _NumberOnLine extends StatelessWidget {
  final int index;
  final int total;
  final double width;

  const _NumberOnLine({
    required this.index,
    required this.total,
    required this.width,
  });

  /// Line colour changes from cyan at the first step to pink at the last.
  Color _colorAt(double step) {
    final double part = total < 2 ? 0 : (step / (total - 1)).clamp(0.0, 1.0);
    return Color.lerp(
          AppColors.glowColors.first,
          AppColors.glowColors.last,
          part,
        ) ??
        AppColors.cyan;
  }

  Widget _line(double from, double to, {required bool isVisible}) {
    return Expanded(
      child: Container(
        width: 3,
        decoration: isVisible
            ? BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [_colorAt(from), _colorAt(to)],
                ),
              )
            : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double step = index.toDouble();

    return SizedBox(
      width: width,
      child: Column(
        children: [
          _line(step - 0.5, step, isVisible: index > 0),
          Container(
            width: 54,
            height: 54,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              gradient: AppColors.beam,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.white, width: 3),
            ),
            child: Text(
              '${index + 1}',
              style: TextStyles.bold.copyWith(
                fontSize: 18,
                color: AppColors.white,
              ),
            ),
          ),
          _line(step, step + 0.5, isVisible: index < total - 1),
        ],
      ),
    );
  }
}

class _StepCard extends StatefulWidget {
  final ProcessStepModel step;

  /// Cards on the left side have text aligned to the line.
  final bool isLeft;

  const _StepCard({required this.step, required this.isLeft});

  @override
  State<_StepCard> createState() => _StepCardState();
}

class _StepCardState extends State<_StepCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final TextAlign align = widget.isLeft ? TextAlign.end : TextAlign.start;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: _isHovered ? 0.18 : 0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: _isHovered
                ? AppColors.glowColors.last
                : AppColors.lineOnDark,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: widget.isLeft
              ? CrossAxisAlignment.end
              : CrossAxisAlignment.start,
          children: [
            Icon(widget.step.icon, size: 28, color: AppColors.cyan),
            const SizedBox(height: 12),
            Text(
              widget.step.title,
              textAlign: align,
              style: TextStyles.h3.copyWith(color: AppColors.white),
            ),
            const SizedBox(height: 6),
            Text(
              widget.step.description,
              textAlign: align,
              style: TextStyles.bodyOnDark,
            ),
          ],
        ),
      ),
    );
  }
}