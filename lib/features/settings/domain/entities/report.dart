class Report {
  final String uid;
  final String email;
  final String message;
  final DateTime createdAt;

  const Report({
    required this.uid,
    required this.email,
    required this.message,
    required this.createdAt,
  });
}