class ImpactModel {
  final int number;

  /// Text just after the number, for example '+' or '%'.
  final String suffix;
  final String title;

  const ImpactModel({
    required this.number,
    required this.title,
    this.suffix = '',
  });
}

/// Numbers shown on the Home and About pages. Change them here one time
/// and both pages update.
class ImpactData {
  static const String title = 'CodeNova in numbers';
  static const String lead = 'One team for your complete product.';

  static const List<ImpactModel> items = [
    ImpactModel(number: 10, title: 'clients served',suffix: '+'),
    ImpactModel(number: 15, title: 'Projects Delivered', suffix: '+'),
    ImpactModel(number: 95, title: 'client satisfied', suffix: '%'),
    ImpactModel(number: 4, title: 'years of experience', suffix: '+'),
  ];
}