enum UserRole {
  admin,
  instructor;

  static UserRole fromName(String? name) =>
      UserRole.values.firstWhere(
        (r) => r.name == name,
        orElse: () => UserRole.instructor,
      );
}