class Hall {
  final String id;
  final String name;

  const Hall({required this.id, required this.name});

  @override
  bool operator ==(Object other) => other is Hall && other.id == id;

  @override
  int get hashCode => id.hashCode;
}