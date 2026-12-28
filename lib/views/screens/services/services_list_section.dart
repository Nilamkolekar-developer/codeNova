import 'package:codenova/common_widgets/gradient_title.dart';
import 'package:codenova/common_widgets/page_section.dart';
import 'package:codenova/common_widgets/responsive_grid.dart';
import 'package:codenova/logic/controller/services_controller.dart';
import 'package:codenova/models/service_item_model.dart';
import 'package:codenova/views/screens/services/service_card.dart';
import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:codenova/utils/responsive_helper.dart';
import 'package:codenova/views/screens/services/services_banner.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Banner, group buttons and service cards of the Services page.
class ServicesListSection extends StatefulWidget {
  const ServicesListSection({super.key});

  @override
  State<ServicesListSection> createState() => _ServicesListSectionState();
}

class _ServicesListSectionState extends State<ServicesListSection> {
  final ServicesController _controller = Get.find<ServicesController>();

  /// Marks the place just above the heading, for the "Browse services" button.
  final GlobalKey _listKey = GlobalKey();

  void _scrollToList() {
    final BuildContext? list = _listKey.currentContext;
    if (list == null) return;
    Scrollable.ensureVisible(
      list,
      // Leaves space for the menu bar above the heading.
      alignment: 0.22,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final int columns = ResponsiveHelper.value(
      context,
      mobile: 1,
      tablet: 2,
      desktop: 3,
    );

    return Column(
      children: [
        ServicesBanner(onBrowse: _scrollToList),
        PageSection(
          style: SectionStyle.tint,
          child: Column(
            children: [
              SizedBox(key: _listKey, width: double.infinity),
              Text(
                ServiceData.label,
                style: TextStyles.bold.copyWith(color: AppColors.magenta),
              ),
              const SizedBox(height: 10),
              GradientTitle(
                title: ServiceData.title,
                glowTitle: ServiceData.titleGlow,
                style: TextStyles.h2(context),
                isCentered: true,
              ),
              const SizedBox(height: 12),
              const Text(
                ServiceData.lead,
                style: TextStyles.lead,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              Obx(_buildFilters),
              const SizedBox(height: 36),
              Obx(() {
                final List<ServiceItemModel> services = _controller.servicesOf(
                  _controller.selectedCategory.value,
                );
                final Set<String> openCards = _controller.openCards.toSet();

                return ResponsiveGrid(
                  rowSizes: [columns],
                  gap: 24,
                  children: [
                    for (final ServiceItemModel service in services)
                      ServiceCard(
                        key: ValueKey<String>(service.title),
                        service: service,
                        isOpen: openCards.contains(service.title),
                        onToggle: () => _controller.toggleCard(service.title),
                      ),
                  ],
                );
              }),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFilters() {
    final ServiceCategory? selected = _controller.selectedCategory.value;

    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 10,
      runSpacing: 10,
      children: [
        _FilterPill(
          title: ServiceData.all,
          count: _controller.servicesOf(null).length,
          isSelected: selected == null,
          onTap: () => _controller.selectCategory(null),
        ),
        for (final ServiceCategory category in _controller.categories)
          _FilterPill(
            title: category.title,
            count: _controller.servicesOf(category).length,
            isSelected: selected == category,
            onTap: () => _controller.selectCategory(category),
          ),
      ],
    );
  }
}

/// Group button with the number of services in it.
class _FilterPill extends StatelessWidget {
  final String title;
  final int count;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterPill({
    required this.title,
    required this.count,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = BorderRadius.circular(30);
    final Color textColor = isSelected ? AppColors.white : AppColors.ink;

    return Semantics(
      button: true,
      selected: isSelected,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          borderRadius: radius,
          gradient: isSelected ? AppColors.beam : null,
          color: isSelected ? null : AppColors.background,
          boxShadow: const [
            BoxShadow(
              color: AppColors.shadow,
              blurRadius: 16,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: radius,
            hoverColor: AppColors.violet.withValues(alpha: 0.1),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(
                      title,
                      style: TextStyles.bold.copyWith(
                        fontSize: 15,
                        color: textColor,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.lineOnDark : AppColors.chip,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '$count',
                      style: TextStyles.small.copyWith(
                        color: textColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}