import 'package:codenova/common_widgets/glass_card.dart';
import 'package:codenova/models/info_model.dart';
import 'package:codenova/themes/app_textstyles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Glass card with an optional drawing, a title and a text.
class InfoCard extends StatelessWidget {
  final InfoModel info;
  final double imageHeight;

  const InfoCard({super.key, required this.info, this.imageHeight = 72});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (info.image.isNotEmpty) ...[
            SvgPicture.asset(
              info.image,
              height: imageHeight,
              excludeFromSemantics: true,
            ),
            const SizedBox(height: 24),
          ],
          Text(info.title, style: TextStyles.h3),
          const SizedBox(height: 10),
          Text(info.description, style: TextStyles.body),
        ],
      ),
    );
  }
}
