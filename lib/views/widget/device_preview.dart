import 'package:codenova/models/platform_model.dart';
import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:codenova/utils/app_enums.dart';
import 'package:codenova/utils/fonts.dart';
import 'package:flutter/material.dart';

/// Sample app inside a phone, browser or desktop window, tilted in 3D.
class DevicePreview extends StatefulWidget {
  final PlatformModel platform;

  const DevicePreview({super.key, required this.platform});

  @override
  State<DevicePreview> createState() => _DevicePreviewState();
}

class _DevicePreviewState extends State<DevicePreview> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final bool isFlat = MediaQuery.disableAnimationsOf(context);

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: SizedBox(
        height: 470,
        child: Stack(
          alignment: Alignment.center,
          children: [
            const Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    radius: 0.6,
                    stops: [0, 0.6, 1],
                    colors: [
                      Color(0x99A78BFF),
                      Color(0x55F3A6DC),
                      Color(0x00F3A6DC),
                    ],
                  ),
                ),
              ),
            ),
            // The key starts the turning animation again for every platform.
            TweenAnimationBuilder<double>(
              key: ValueKey<AppPlatform>(widget.platform.type),
              tween: Tween<double>(
                begin: isFlat ? 0 : -0.95,
                end: isFlat || _isHovered ? 0 : -0.26,
              ),
              duration: const Duration(milliseconds: 550),
              curve: Curves.easeOutCubic,
              child: widget.platform.isPhone
                  ? _PhoneFrame(type: widget.platform.type)
                  : _DesktopFrame(type: widget.platform.type),
              builder: (context, angle, child) => Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.0008)
                  ..rotateY(angle)
                  ..rotateX(angle * -0.3),
                child: child,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

const List<BoxShadow> _shadow = [
  BoxShadow(
    color: Color(0x66170D55),
    blurRadius: 48,
    offset: Offset(-14, 26),
  ),
];

const TextStyle _text = TextStyle(
  fontFamily: Fonts.body,
  fontSize: 13,
  height: 1.4,
  color: AppColors.ink,
);

final TextStyle _textBold = _text.copyWith(fontWeight: FontWeight.w700);
final TextStyle _textDim = _text.copyWith(color: AppColors.inkDim);

class _PhoneFrame extends StatelessWidget {
  final AppPlatform type;

  const _PhoneFrame({required this.type});

  @override
  Widget build(BuildContext context) {
    final bool isIos = type == AppPlatform.ios;
    final double radius = isIos ? 40 : 28;

    return Container(
      width: 236,
      height: 440,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color(0xFF04050D),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: const Color(0xFF8FA2FF)),
        boxShadow: _shadow,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius - 9),
        child: ColoredBox(
          color: AppColors.background,
          child: Column(
            children: [
              SizedBox(
                height: 32,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('9:41', style: _textBold),
                          Text('5G', style: _textBold),
                        ],
                      ),
                    ),
                    Container(
                      width: isIos ? 62 : 12,
                      height: isIos ? 17 : 12,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(14, 12, 14, 0),
                  child: _OrderList(
                    isButtonWide: true,
                    buttonRadius: isIos ? 10 : 24,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.fromLTRB(8, 11, 8, 15),
                decoration: const BoxDecoration(
                  border: Border(top: BorderSide(color: AppColors.line)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text('Menu', style: _textDim),
                    Text(
                      'Order',
                      style: _textBold.copyWith(color: AppColors.magenta),
                    ),
                    Text('You', style: _textDim),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DesktopFrame extends StatelessWidget {
  final AppPlatform type;

  const _DesktopFrame({required this.type});

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = BorderRadius.circular(
      type == AppPlatform.windows ? 6 : 14,
    );

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 600),
      child: Container(
        height: 380,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: radius,
          boxShadow: _shadow,
        ),
        foregroundDecoration: BoxDecoration(
          borderRadius: radius,
          border: Border.all(color: const Color(0xFF8FA2FF)),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final bool isSmall = constraints.maxWidth < 420;
            return Column(
              children: [
                _TitleBar(type: type),
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _SideMenu(width: isSmall ? 84 : 136),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.all(isSmall ? 12 : 18),
                          child: const _OrderList(
                            isButtonWide: false,
                            buttonRadius: 10,
                          ),
                        ),
                      ),
                    ],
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

class _TitleBar extends StatelessWidget {
  final AppPlatform type;

  const _TitleBar({required this.type});

  Widget _dot(Color color) {
    return Container(
      width: 11,
      height: 11,
      margin: const EdgeInsets.only(right: 7),
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }

  List<Widget> _items() {
    const Color grey = Color(0xFF6672AD);

    switch (type) {
      case AppPlatform.windows:
        return [
          Expanded(child: Text('Tiffin', style: _textBold)),
          const Icon(Icons.remove, size: 16, color: AppColors.ink),
          const SizedBox(width: 18),
          const Icon(Icons.crop_square, size: 14, color: AppColors.ink),
          const SizedBox(width: 18),
          const Icon(Icons.close, size: 16, color: AppColors.ink),
        ];
      case AppPlatform.macos:
        return [
          _dot(const Color(0xFFFF5F57)),
          _dot(const Color(0xFFFEBC2E)),
          _dot(const Color(0xFF28C840)),
          Expanded(
            child: Text(
              'Tiffin',
              style: _textBold,
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(width: 54),
        ];
      case AppPlatform.web:
      case AppPlatform.android:
      case AppPlatform.ios:
        return [
          _dot(grey),
          _dot(grey),
          _dot(grey),
          const SizedBox(width: 6),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'tiffin.example/orders',
                style: _text,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 34,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      color: const Color(0xFFE6DFFF),
      child: Row(children: _items()),
    );
  }
}

class _SideMenu extends StatelessWidget {
  final double width;

  const _SideMenu({required this.width});

  @override
  Widget build(BuildContext context) {
    const List<String> items = ['Orders', 'Menu', 'Offers', 'Account'];
    final double space = width < 100 ? 6 : 12;

    return Container(
      width: width,
      color: AppColors.indigo,
      padding: EdgeInsets.symmetric(horizontal: space, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Tiffin', style: _textBold.copyWith(fontSize: 15, color: AppColors.white)),
          const SizedBox(height: 12),
          for (int i = 0; i < items.length; i++)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
              decoration: BoxDecoration(
                color: i == 0 ? AppColors.violet : null,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                items[i],
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: _text.copyWith(
                  color: i == 0 ? AppColors.white : AppColors.dim,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _OrderList extends StatelessWidget {
  final bool isButtonWide;
  final double buttonRadius;

  const _OrderList({required this.isButtonWide, required this.buttonRadius});

  static const List<(String, String, String, Color, IconData)> _items = [
    ('Masala chai', '2 cups', '₹80', Color(0xFFE07A1F), Icons.emoji_food_beverage_rounded),
    ('Veg sandwich', '1 plate', '₹120', Color(0xFF3E9B45), Icons.lunch_dining_rounded),
    ('Cold coffee', '1 glass', '₹140', Color(0xFF7A4FD6), Icons.local_cafe_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: isButtonWide
          ? CrossAxisAlignment.stretch
          : CrossAxisAlignment.start,
      children: [
        Text(
          'Your order',
          style: TextStyles.h3.copyWith(fontSize: 17),
        ),
        const SizedBox(height: 8),
        for (final (
              String name,
              String count,
              String price,
              Color color,
              IconData icon,
            )
            in _items)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: AppColors.line)),
            ),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Icon(icon, size: 22, color: color),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: _textBold,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(count, style: _textDim),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                Text(price, style: _textBold),
              ],
            ),
          ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
          decoration: BoxDecoration(
            gradient: AppColors.beam,
            borderRadius: BorderRadius.circular(buttonRadius),
          ),
          child: Text(
            'Pay ₹340',
            textAlign: TextAlign.center,
            style: _textBold.copyWith(color: AppColors.white),
          ),
        ),
      ],
    );
  }
}