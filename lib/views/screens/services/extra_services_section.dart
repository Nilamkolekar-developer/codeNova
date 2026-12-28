import 'package:codenova/common_widgets/gradient_title.dart';
import 'package:codenova/common_widgets/page_section.dart';
import 'package:codenova/common_widgets/responsive_grid.dart';
import 'package:codenova/models/extra_service_model.dart';
import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:codenova/utils/responsive_helper.dart';
import 'package:flutter/material.dart';

/// Small cards for extra services, four in a row on a computer.
class ExtraServicesSection extends StatelessWidget {
  const ExtraServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final int columns = ResponsiveHelper.value(
      context,
      mobile: 1,
      tablet: 2,
      desktop: 4,
    );

    return PageSection(
      child: Column(
        children: [
          Text(
            ExtraServiceData.label,
            style: TextStyles.bold.copyWith(color: AppColors.magenta),
          ),
          const SizedBox(height: 10),
          GradientTitle(
            title: ExtraServiceData.title,
            glowTitle: ExtraServiceData.titleGlow,
            style: TextStyles.h2(context),
            isCentered: true,
          ),
          const SizedBox(height: 12),
          const Text(
            ExtraServiceData.lead,
            style: TextStyles.lead,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 40),
          ResponsiveGrid(
            rowSizes: [columns],
            children: [
              for (final ExtraServiceModel service in ExtraServiceData.services)
                _ExtraServiceCard(service: service),
            ],
          ),
        ],
      ),
    );
  }
}

/// Lavender card. With the mouse on it, it becomes white and the icon
/// gets colour.
class _ExtraServiceCard extends StatefulWidget {
  final ExtraServiceModel service;

  const _ExtraServiceCard({required this.service});

  @override
  State<_ExtraServiceCard> createState() => _ExtraServiceCardState();
}

class _ExtraServiceCardState extends State<_ExtraServiceCard> {
  static const Duration _duration = Duration(milliseconds: 220);

  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: _duration,
        transform: Matrix4.translationValues(0, _isHovered ? -6 : 0, 0),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: _isHovered ? AppColors.background : AppColors.tint,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: _isHovered ? AppColors.magenta : AppColors.line,
          ),
          boxShadow: [
            if (_isHovered)
              const BoxShadow(
                color: AppColors.shadow,
                blurRadius: 34,
                offset: Offset(0, 16),
              ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedContainer(
              duration: _duration,
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: _isHovered ? AppColors.magenta : AppColors.background,
                borderRadius: BorderRadius.circular(15),
                boxShadow: const [
                  BoxShadow(
                    color: AppColors.shadow,
                    blurRadius: 12,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: Icon(
                widget.service.icon,
                size: 26,
                color: _isHovered ? AppColors.white : AppColors.magenta,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              widget.service.title,
              style: TextStyles.h3.copyWith(fontSize: 19),
            ),
            const SizedBox(height: 8),
            Text(
              widget.service.description,
              style: TextStyles.body.copyWith(fontSize: 15, height: 1.55),
            ),
          ],
        ),
      ),
    );
  }
}