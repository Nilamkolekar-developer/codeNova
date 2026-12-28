import 'package:codenova/utils/app_enums.dart';

/// One row of the technology table.
/// Order of [support]: Android, iOS, Web, Windows, macOS.
class TechSupportModel {
  final String name;
  final List<SupportLevel> support;

  const TechSupportModel({required this.name, required this.support});
}
