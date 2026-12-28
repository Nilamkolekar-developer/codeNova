import 'package:codenova/logic/controller/pointer_controller.dart';
import 'package:codenova/themes/app_colors.dart';
import 'package:codenova/views/widget/site_footer.dart';
import 'package:codenova/views/widget/site_nav_bar.dart';
import 'package:codenova/views/widget/site_top_bar.dart';
import 'package:codenova/views/widget/space_background.dart';
import 'package:codenova/views/widget/whatsapp_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Common layout of every page: stars, scrolling content, menu bar, footer
/// and the WhatsApp and "back to top" buttons.
class SitePage extends StatefulWidget {
  final String currentRoute;
  final List<Widget> sections;

  const SitePage({
    super.key,
    required this.currentRoute,
    required this.sections,
  });

  @override
  State<SitePage> createState() => _SitePageState();
}

class _SitePageState extends State<SitePage> {
  final PointerController _pointer = Get.find<PointerController>();
  final ScrollController _scroll = ScrollController();
  final ValueNotifier<bool> _isTopButtonVisible = ValueNotifier<bool>(false);

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  void _onScroll() => _isTopButtonVisible.value = _scroll.offset > 500;

  void _goToTop() {
    _scroll.animateTo(
      0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _scroll.dispose();
    _isTopButtonVisible.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: MouseRegion(
        opaque: false,
        onHover: (event) => _pointer.update2D(
          event.localPosition,
          MediaQuery.sizeOf(context),
        ),
        child: Stack(
          children: [
            const Positioned.fill(child: SpaceBackground()),
            Positioned.fill(
              child: SingleChildScrollView(
                controller: _scroll,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [...widget.sections, const SiteFooter()],
                ),
              ),
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: SafeArea(
                bottom: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SiteTopBar(),
                    SiteNavBar(currentRoute: widget.currentRoute),
                  ],
                ),
              ),
            ),
            Positioned(
              right: 26,
              bottom: 98,
              child: ValueListenableBuilder<bool>(
                valueListenable: _isTopButtonVisible,
                builder: (context, isVisible, child) =>
                    isVisible ? _TopButton(onTap: _goToTop) : const SizedBox(),
              ),
            ),
            const Positioned(right: 22, bottom: 22, child: WhatsAppButton()),
          ],
        ),
      ),
    );
  }
}

class _TopButton extends StatelessWidget {
  final VoidCallback onTap;

  const _TopButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.background,
      elevation: 6,
      shadowColor: AppColors.indigo,
      shape: const CircleBorder(side: BorderSide(color: AppColors.line)),
      child: IconButton(
        onPressed: onTap,
        tooltip: 'Back to top',
        padding: const EdgeInsets.all(14),
        icon: const Icon(
          Icons.arrow_upward_rounded,
          color: AppColors.magenta,
        ),
      ),
    );
  }
}