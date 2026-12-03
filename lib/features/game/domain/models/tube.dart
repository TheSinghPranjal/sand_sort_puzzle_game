import 'sand.dart';

/// Immutable tube. [layers] are ordered bottom -> top.
class Tube {
  Tube({
    required this.id,
    required List<Sand> layers,
    required this.capacity,
    this.isExtraTube = false,
  }) : layers = List.unmodifiable(layers);

  final int id;
  final List<Sand> layers;
  final int capacity;
  final bool isExtraTube;

  bool get isEmpty => layers.isEmpty;
  bool get isFull => layers.length >= capacity;
  int get freeSlots => capacity - layers.length;
  Sand? get topSand => layers.isEmpty ? null : layers.last;
  int? get topColor => layers.isEmpty ? null : layers.last.colorId;

  bool get isUniform =>
      layers.isNotEmpty &&
      layers.every((b) => b.colorId == layers.first.colorId);

  List<int> get colorIds => [for (final b in layers) b.colorId];

  Tube copyWith({List<Sand>? layers, bool? isExtraTube}) => Tube(
    id: id,
    layers: layers ?? this.layers,
    capacity: capacity,
    isExtraTube: isExtraTube ?? this.isExtraTube,
  );

  Tube push(Sand sand) => copyWith(layers: [...layers, sand]);
  Tube pop() => copyWith(layers: layers.sublist(0, layers.length - 1));

  Map<String, dynamic> toJson() => {
    'id': id,
    'cap': capacity,
    'x': isExtraTube,
    'b': [for (final b in layers) b.toJson()],
  };

  factory Tube.fromJson(Map<String, dynamic> json) => Tube(
    id: json['id'] as int,
    capacity: json['cap'] as int,
    isExtraTube: json['x'] as bool? ?? false,
    layers: [
      for (final b in json['b'] as List)
        Sand.fromJson(Map<String, dynamic>.from(b as Map)),
    ],
  );

  @override
  String toString() => 'Tube#$id$colorIds${isExtraTube ? '+' : ''}';
}
