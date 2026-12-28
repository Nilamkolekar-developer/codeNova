/// Title, text and optional drawing. Used for technologies, steps,
/// logo meaning, promises and questions.
class InfoModel {
  final String title;
  final String description;
  final String image;

  const InfoModel({
    required this.title,
    required this.description,
    this.image = '',
  });
}
