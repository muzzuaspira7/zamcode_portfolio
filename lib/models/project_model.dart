class ProjectModel {
  final int id;
  final String title;
  final String image;
  final String subtitle;
  final List<String> techUsed;
  final String playstore;
  final String description;

  ProjectModel({
    required this.id,
    required this.title,
    required this.image,
    required this.subtitle,
    required this.techUsed,
    required this.playstore,
    required this.description,
  });
}
