class Hall {
  final String id;
  final String name;

  const Hall({required this.id, required this.name});

  static const List<Hall> mock = [
    Hall(id: 'a204', name: 'Hall A-204'),
    Hall(id: 'b101', name: 'Hall B-101'),
    Hall(id: 'c302', name: 'Hall C-302'),
  ];

  @override
  bool operator ==(Object other) => other is Hall && other.id == id;

  @override
  int get hashCode => id.hashCode;
}