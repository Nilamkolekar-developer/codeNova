import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:flutter/material.dart';

enum AppButtonType { glow, outline, white }

class AppButton extends StatefulWidget {
  final VoidCallback onTap;
  final String title;
  final AppButtonType type;
  final IconData? icon;
  final bool isSmall;

  /// Only for the outline button: true on a dark banner.
  final bool isOnDark;

  const AppButton({
    super.key,
    required this.onTap,
    required this.title,
    this.type = AppButtonType.glow,
    this.icon,
    this.isSmall = false,
    this.isOnDark = false,
  });

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  bool _isActive = false;

  void _setActive(bool value) => setState(() => _isActive = value);

  @override
  Widget build(BuildContext context) {
    final bool isGlow = widget.type == AppButtonType.glow;
    final bool isOutline = widget.type == AppButtonType.outline;
    final Color textColor = widget.type == AppButtonType.white
        ? AppColors.violet
        : isOutline && !widget.isOnDark
        ? AppColors.ink
        : AppColors.white;
    final Color lineColor = widget.isOnDark ? Colors.white : AppColors.violet;
    final IconData? icon = widget.icon;
    final BorderRadius radius = BorderRadius.circular(40);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      transform: Matrix4.translationValues(0, _isActive ? -2 : 0, 0),
      decoration: BoxDecoration(
        borderRadius: radius,
        gradient: isGlow ? AppColors.beam : null,
        color: isGlow
            ? null
            : isOutline
            ? lineColor.withValues(alpha: _isActive ? 0.18 : 0.08)
            : Colors.white,
        border: isOutline
            ? Border.all(color: lineColor.withValues(alpha: 0.4))
            : null,
        boxShadow: [
          if (isGlow)
            BoxShadow(
              color: AppColors.magenta.withValues(alpha: _isActive ? 0.5 : 0.3),
              blurRadius: _isActive ? 34 : 24,
              offset: const Offset(0, 8),
            ),
        ],
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: radius,
          onTap: widget.onTap,
          onHover: _setActive,
          onFocusChange: _setActive,
          focusColor: Colors.white.withValues(alpha: 0.25),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: widget.isSmall ? 22 : 28,
              vertical: widget.isSmall ? 12 : 16,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    widget.title,
                    textAlign: TextAlign.center,
                    style: TextStyles.bold.copyWith(color: textColor),
                  ),
                ),
                if (icon != null) ...[
                  const SizedBox(width: 14),
                  Icon(icon, size: 19, color: textColor),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}