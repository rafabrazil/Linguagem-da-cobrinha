class MapNode {
  final String id;
  final String title;
  final String? lessonId; // Optional: Links node to a completable lesson
  final List<MapNode> children;

  MapNode({
    required this.id,
    required this.title,
    this.lessonId,
    this.children = const [],
  });
}
