/// A single sand. [id] is unique within a board and is used to track the sand
/// through moves/animations (and to prove no sand is duplicated or lost).
class Sand {
  const Sand({required this.id, required this.colorId});

  final int id;
  final int colorId;

  Map<String, dynamic> toJson() => {'i': id, 'c': colorId};

  factory Sand.fromJson(Map<String, dynamic> json) =>
      Sand(id: json['i'] as int, colorId: json['c'] as int);

  @override
  bool operator ==(Object other) =>
      other is Sand && other.id == id && other.colorId == colorId;

  @override
  int get hashCode => Object.hash(id, colorId);

  @override
  String toString() => 'Sand($id:c$colorId)';
}
