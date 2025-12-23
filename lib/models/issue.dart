class Issue {
  final String id;
  final String title;
  final String description;
  final String location;
  final String department;
  final String status;
  final double progress;
  final DateTime reportedAt;
  final bool isEmergency;
  final int supportCount;

  Issue({
    required this.id,
    required this.title,
    required this.description,
    required this.location,
    required this.department,
    required this.status,
    required this.progress,
    required this.reportedAt,
    this.isEmergency = false,
    this.supportCount = 0,
  });
}
