/// 태그 엔티티
class TagEntity {
  final int id;
  final String name;

  TagEntity({
    required this.id,
    required this.name,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TagEntity && other.id == id && other.name == name;
  }

  @override
  int get hashCode => Object.hash(id, name);

  @override
  String toString() => 'TagEntity(id: $id, name: $name)';
}
