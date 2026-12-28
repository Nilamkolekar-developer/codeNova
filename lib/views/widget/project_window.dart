import 'package:codenova/models/hero_model.dart';
import 'package:codenova/models/platform_model.dart';
import 'package:codenova/models/static_data.dart';
import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:flutter/material.dart';

/// Window that shows a project going from idea to launch, again and again.
class ProjectWindow extends StatefulWidget {
  const ProjectWindow({super.key});

  @override
  State<ProjectWindow> createState() => _ProjectWindowState();
}

class _ProjectWindowState extends State<ProjectWindow>
    with SingleTickerProviderStateMixin {
  /// Part of the time used for the steps. The rest shows the finished project.
  static const double _workPart = 0.72;

  late final AnimationController _animation;

  @override
  void initState() {
    super.initState();
    _animation = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 11),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _animation.value = 1;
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
    return ExcludeSemantics(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            final double progress = (_animation.value / _workPart).clamp(
              0.0,
              1.0,
            );
            return Stack(
              clipBehavior: Clip.none,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 34, bottom: 30),
                  child: _Window(progress: progress),
                ),
                const Positioned(top: 0, right: 0, child: _DeviceBadge()),
                Positioned(
                  left: 22,
                  bottom: 0,
                  child: AnimatedOpacity(
                    opacity: progress >= 1 ? 1 : 0,
                    duration: const Duration(milliseconds: 350),
                    child: const _LiveBadge(),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _Window extends StatelessWidget {
  final double progress;

  const _Window({required this.progress});

  Widget _dot(Color color) {
    return Container(
      width: 12,
      height: 12,
      margin: const EdgeInsets.only(right: 8),
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }

  @override
  Widget build(BuildContext context) {
    const List<ProjectStepModel> steps = HeroData.steps;
    final double position = progress * steps.length;

    return Container(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        color: const Color(0xB3190C5C),
        border: Border.all(color: AppColors.lineOnDark),
        boxShadow: const [
          BoxShadow(
            color: Color(0x660D063D),
            blurRadius: 50,
            offset: Offset(0, 24),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _dot(const Color(0xFFFF6F61)),
              _dot(const Color(0xFFFFC93C)),
              _dot(const Color(0xFF3DDC84)),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: Text(
                  HeroData.windowTitle,
                  style: TextStyles.h3.copyWith(color: AppColors.white),
                ),
              ),
              Text(
                '${(progress * 100).round()}%',
                style: TextStyles.h3.copyWith(color: AppColors.cyan),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            height: 8,
            width: double.infinity,
            alignment: Alignment.centerLeft,
            decoration: BoxDecoration(
              color: AppColors.chipOnDark,
              borderRadius: BorderRadius.circular(8),
            ),
            child: FractionallySizedBox(
              widthFactor: progress,
              child: Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: AppColors.glowColors),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          for (int i = 0; i < steps.length; i++)
            _StepRow(
              step: steps[i],
              isDone: position >= i + 1,
              isActive: position >= i && position < i + 1,
            ),
        ],
      ),
    );
  }
}

class _StepRow extends StatelessWidget {
  final ProjectStepModel step;
  final bool isDone;
  final bool isActive;

  const _StepRow({
    required this.step,
    required this.isDone,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    final Color statusColor = isDone
        ? const Color(0xFF6BEBA4)
        : isActive
        ? AppColors.cyan
        : AppColors.dim;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      margin: const EdgeInsets.only(top: 6),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: isActive ? AppColors.chipOnDark : const Color(0x00FFFFFF),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: isDone ? AppColors.beam : null,
              color: isDone ? null : AppColors.chipOnDark,
            ),
            child: Icon(
              isDone ? Icons.check_rounded : step.icon,
              size: 20,
              color: isActive ? AppColors.cyan : AppColors.white,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              step.title,
              style: TextStyles.bold.copyWith(
                color: isDone || isActive ? AppColors.white : AppColors.dim,
              ),
            ),
          ),
          Text(
            isDone
                ? HeroData.stepDone
                : isActive
                ? HeroData.stepActive
                : HeroData.stepNext,
            style: TextStyles.small.copyWith(
              color: statusColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

const List<BoxShadow> _badgeShadow = [
  BoxShadow(color: Color(0x590D063D), blurRadius: 26, offset: Offset(0, 12)),
];

/// White box with the five platform icons.
class _DeviceBadge extends StatelessWidget {
  const _DeviceBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: _badgeShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final PlatformModel platform in StaticData.platforms)
                Padding(
                  padding: const EdgeInsets.only(right: 9),
                  child: Icon(platform.icon, size: 22, color: AppColors.violet),
                ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            HeroData.badge,
            style: TextStyles.small.copyWith(
              color: AppColors.ink,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

/// Shown when the project reaches 100%.
class _LiveBadge extends StatelessWidget {
  const _LiveBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        gradient: AppColors.beam,
        borderRadius: BorderRadius.circular(18),
        boxShadow: _badgeShadow,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.rocket_launch_rounded,
            size: 22,
            color: AppColors.white,
          ),
          const SizedBox(width: 10),
          Text(
            HeroData.liveBadge,
            style: TextStyles.bold.copyWith(color: AppColors.white),
          ),
        ],
      ),
    );
  }
}