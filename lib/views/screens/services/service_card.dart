import 'package:codenova/common_widgets/glass_card.dart';
import 'package:codenova/models/service_item_model.dart';
import 'package:codenova/routes/app_navigator.dart';
import 'package:codenova/routes/routes_string.dart';
import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:flutter/material.dart';

/// One service. "What's included" opens the list, "Enquire" opens Contact.
class ServiceCard extends StatefulWidget {
  final ServiceItemModel service;
  final bool isOpen;
  final VoidCallback onToggle;

  const ServiceCard({
    super.key,
    required this.service,
    required this.isOpen,
    required this.onToggle,
  });

  @override
  State<ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<ServiceCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final ServiceItemModel service = widget.service;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GlassCard(
        padding: const EdgeInsets.fromLTRB(28, 30, 28, 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedRotation(
              duration: const Duration(milliseconds: 220),
              turns: _isHovered ? 0.02 : 0,
              child: Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: service.colors,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: service.colors.last.withValues(alpha: 0.3),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Icon(service.icon, size: 32, color: AppColors.white),
              ),
            ),
            const SizedBox(height: 24),
            Text(service.title, style: TextStyles.h3),
            const SizedBox(height: 10),
            Text(service.description, style: TextStyles.body),
            const SizedBox(height: 22),
            // Keeps the buttons of all cards in a row on one line.
            const Spacer(),
            const Divider(color: AppColors.line, height: 1),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  _CardButton(
                    title: ServiceData.included,
                    icon: widget.isOpen
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    color: AppColors.ink,
                    onTap: widget.onToggle,
                  ),
                  _CardButton(
                    title: ServiceData.enquire,
                    icon: Icons.arrow_forward_rounded,
                    color: AppColors.magenta,
                    onTap: () => AppNavigator.open(Routes.contactScreen),
                  ),
                ],
              ),
            ),
            if (widget.isOpen) _IncludedList(points: service.included),
          ],
        ),
      ),
    );
  }
}

class _CardButton extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _CardButton({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        foregroundColor: color,
        minimumSize: const Size(44, 44),
        padding: const EdgeInsets.symmetric(horizontal: 6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: TextStyles.bold.copyWith(fontSize: 15, color: color),
          ),
          const SizedBox(width: 6),
          Icon(icon, size: 20, color: color),
        ],
      ),
    );
  }
}

class _IncludedList extends StatelessWidget {
  final List<String> points;

  const _IncludedList({required this.points});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(6, 8, 6, 10),
      child: Column(
        children: [
          for (final String point in points)
            Padding(
              padding: const EdgeInsets.only(bottom: 9),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.check_circle_rounded,
                    size: 20,
                    color: AppColors.violet,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      point,
                      style: TextStyles.body.copyWith(
                        fontSize: 15,
                        height: 1.4,
                        color: AppColors.ink,
                      ),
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