import 'package:codenova/common_widgets/glass_card.dart';
import 'package:codenova/common_widgets/gradient_title.dart';
import 'package:codenova/common_widgets/page_section.dart';
import 'package:codenova/common_widgets/responsive_grid.dart';
import 'package:codenova/models/team_model.dart';
import 'package:codenova/services/launcher_service.dart';
import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:codenova/utils/app_assets.dart';
import 'package:codenova/utils/responsive_helper.dart';
import 'package:flutter/material.dart';

class TeamSection extends StatelessWidget {
  const TeamSection({super.key});

  @override
  Widget build(BuildContext context) {
    if (TeamData.members.isEmpty) return const SizedBox.shrink();

    final int columns = ResponsiveHelper.value(
      context,
      mobile: 1,
      tablet: 2,
      desktop: 4,
    );

    return PageSection(
      child: Column(
        children: [
          GradientTitle(
            title: TeamData.title,
            glowTitle: TeamData.titleGlow,
            style: TextStyles.h2(context),
            isCentered: true,
          ),
          const SizedBox(height: 36),
          if (TeamData.members.length == 1)
            _FounderCard(member: TeamData.members.first)
          else
            ResponsiveGrid(
              rowSizes: [columns],
              children: [
                for (final TeamModel member in TeamData.members)
                  _TeamCard(member: member),
              ],
            ),
        ],
      ),
    );
  }
}

/// One wide card: big photo on the left, details on the right.
class _FounderCard extends StatelessWidget {
  final TeamModel member;

  const _FounderCard({required this.member});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = ResponsiveHelper.isMobile(context);
    final TextAlign align = isMobile ? TextAlign.center : TextAlign.start;

    final Widget details = Column(
      crossAxisAlignment: isMobile
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        Text(
          member.name,
          style: TextStyles.h3.copyWith(fontSize: 30),
          textAlign: align,
        ),
        const SizedBox(height: 4),
        Text(
          member.role,
          style: TextStyles.bold.copyWith(color: AppColors.magenta),
          textAlign: align,
        ),
        const SizedBox(height: 14),
        Text(member.about, style: TextStyles.body, textAlign: align),
        const SizedBox(height: 20),
        _SkillList(skills: member.skills, isCentered: isMobile),
        if (member.linkedIn.isNotEmpty) _LinkedInButton(url: member.linkedIn),
      ],
    );

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 940),
      child: GlassCard(
        padding: EdgeInsets.all(isMobile ? 26 : 42),
        child: isMobile
            ? Column(
                children: [
                  _Avatar(member: member, size: 160),
                  const SizedBox(height: 24),
                  details,
                ],
              )
            : Row(
                children: [
                  _Avatar(member: member, size: 210),
                  const SizedBox(width: 42),
                  Expanded(child: details),
                ],
              ),
      ),
    );
  }
}

/// Smaller card, used only when there is more than one person.
class _TeamCard extends StatelessWidget {
  final TeamModel member;

  const _TeamCard({required this.member});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 30),
      child: Column(
        children: [
          _Avatar(member: member, size: 116),
          const SizedBox(height: 20),
          Text(
            member.name,
            style: TextStyles.h3,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            member.role,
            style: TextStyles.bold.copyWith(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColors.magenta,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            member.about,
            style: TextStyles.body.copyWith(height: 1.55),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 18),
          _SkillList(skills: member.skills, isCentered: true),
          if (member.linkedIn.isNotEmpty) _LinkedInButton(url: member.linkedIn),
        ],
      ),
    );
  }
}

class _SkillList extends StatelessWidget {
  final List<String> skills;
  final bool isCentered;

  const _SkillList({required this.skills, required this.isCentered});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: isCentered ? WrapAlignment.center : WrapAlignment.start,
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final String skill in skills)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: BoxDecoration(
              color: AppColors.chip,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              skill,
              style: TextStyles.small.copyWith(
                color: AppColors.ink,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
      ],
    );
  }
}

class _LinkedInButton extends StatelessWidget {
  final String url;

  const _LinkedInButton({required this.url});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: TextButton.icon(
        onPressed: () => LauncherService.open(Uri.parse(url)),
        icon: const Icon(Icons.link_rounded, size: 20),
        label: const Text('LinkedIn'),
      ),
    );
  }
}

/// Round photo with a gradient ring. Without a photo it shows an icon.
class _Avatar extends StatelessWidget {
  final TeamModel member;
  final double size;

  const _Avatar({required this.member, required this.size});

  @override
  Widget build(BuildContext context) {
    final Widget icon = Icon(member.icon, size: size * 0.42, color: AppColors.violet);

    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(4),
      decoration: const BoxDecoration(
        gradient: AppColors.beam,
        shape: BoxShape.circle,
      ),
      child: ClipOval(
        child: ColoredBox(
          color: AppColors.tint,
          child: member.photo.isEmpty
              ? icon
              : Image.asset(
                  '${AppAssets.imagePath}${member.photo}',
                  fit: BoxFit.cover,
                  filterQuality: FilterQuality.medium,
                  semanticLabel: member.name,
                  errorBuilder: (context, error, stackTrace) => icon,
                ),
        ),
      ),
    );
  }
}