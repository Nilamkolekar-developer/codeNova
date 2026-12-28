import 'package:codenova/common_widgets/buttons.dart';
import 'package:codenova/common_widgets/glass_card.dart';
import 'package:codenova/common_widgets/gradient_title.dart';
import 'package:codenova/common_widgets/page_section.dart';
import 'package:codenova/common_widgets/responsive_grid.dart';
import 'package:codenova/models/step_model.dart';
import 'package:codenova/routes/app_navigator.dart';
import 'package:codenova/routes/routes_string.dart';
import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:codenova/utils/constants/device_type.dart';
import 'package:codenova/utils/responsive_helper.dart';
import 'package:flutter/material.dart';

/// Four numbered steps, from the idea to the finished app.
class StepsSection extends StatelessWidget {
  const StepsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return PageSection(
      child: Column(
        children: [
          Text(
            StepData.label,
            style: TextStyles.bold.copyWith(color: AppColors.magenta),
          ),
          const SizedBox(height: 10),
          GradientTitle(
            title: StepData.title,
            glowTitle: StepData.titleGlow,
            style: TextStyles.h2(context),
            isCentered: true,
          ),
          const SizedBox(height: 12),
          const Text(
            StepData.lead,
            style: TextStyles.lead,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 40),
          _buildSteps(context),
          const SizedBox(height: 40),
          AppButton(
            title: StepData.button,
            icon: Icons.arrow_forward_rounded,
            onTap: () => AppNavigator.open(Routes.contactScreen),
          ),
        ],
      ),
    );
  }

  Widget _buildSteps(BuildContext context) {
    final List<Widget> cards = [
      for (int i = 0; i < StepData.steps.length; i++)
        _StepCard(step: StepData.steps[i], number: i + 1),
    ];

    switch (ResponsiveHelper.getDeviceType(context)) {
      // One row with arrows between the cards.
      case DeviceType.desktop:
        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (int i = 0; i < cards.length; i++) ...[
                if (i > 0) const _Arrow(icon: Icons.arrow_forward_rounded),
                Expanded(child: cards[i]),
              ],
            ],
          ),
        );
      case DeviceType.tablet:
        return ResponsiveGrid(rowSizes: const [2], children: cards);
      // One below the other with arrows pointing down.
      case DeviceType.mobile:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (int i = 0; i < cards.length; i++) ...[
              if (i > 0) const _Arrow(icon: Icons.arrow_downward_rounded),
              cards[i],
            ],
          ],
        );
    }
  }
}

class _Arrow extends StatelessWidget {
  final IconData icon;

  const _Arrow({required this.icon});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 36,
      height: 40,
      child: Center(child: Icon(icon, size: 24, color: AppColors.magenta)),
    );
  }
}

class _StepCard extends StatelessWidget {
  final StepModel step;
  final int number;

  const _StepCard({required this.step, required this.number});

  @override
  Widget build(BuildContext context) {
    // Inside a row of equal height the last box stays at the bottom.
    final bool isPhone = ResponsiveHelper.isMobile(context);

    return GlassCard(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(17),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: step.colors,
                  ),
                ),
                child: Icon(step.icon, size: 29, color: AppColors.white),
              ),
              const Spacer(),
              Text(
                '${StepData.step} $number',
                style: TextStyles.bold.copyWith(color: step.colors.last),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(step.title, style: TextStyles.h3.copyWith(fontSize: 20)),
          const SizedBox(height: 8),
          Text(
            step.description,
            style: TextStyles.body.copyWith(height: 1.55),
          ),
          const SizedBox(height: 20),
          if (!isPhone) const Spacer(),
          _ResultBox(text: step.result),
        ],
      ),
    );
  }
}

/// Light box that tells what the client gets after the step.
class _ResultBox extends StatelessWidget {
  final String text;

  const _ResultBox({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: AppColors.tint,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.check_circle_rounded,
            size: 20,
            color: Color(0xFF12833F),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(StepData.youGet, style: TextStyles.small),
                Text(
                  text,
                  style: TextStyles.bold.copyWith(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}