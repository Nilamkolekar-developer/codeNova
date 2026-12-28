import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:flutter/material.dart';

/// Rounded button that can be selected. Used for platforms and needs.
class ChoicePill extends StatelessWidget {
  final String title;
  final bool isSelected;
  final IconData? icon;
  final VoidCallback onTap;

  const ChoicePill({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final Color color = isSelected ? AppColors.white : AppColors.ink;
    final BorderRadius radius = BorderRadius.circular(30);

    return Semantics(
      button: true,
      selected: isSelected,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          borderRadius: radius,
          gradient: isSelected ? AppColors.beam : null,
          color: isSelected ? null : AppColors.background,
          border: Border.all(
            color: isSelected ? Colors.transparent : AppColors.fieldBorder,
          ),
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: radius,
            hoverColor: AppColors.violet.withValues(alpha: 0.1),
            focusColor: AppColors.violet.withValues(alpha: 0.2),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[
                    Icon(
                      icon,
                      size: 19,
                      color: isSelected ? AppColors.white : AppColors.violet,
                    ),
                    const SizedBox(width: 8),
                  ],
                  Flexible(
                    child: Text(
                      title,
                      style: TextStyles.bold.copyWith(
                        fontSize: 15,
                        color: color,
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