class Note {
  String id;
  String title;
  String description;
  DateTime dateTime;
  int color;
  List<dynamic>? delta;
  bool isFavorite;
  Note({
    this.isFavorite = false,
    required this.title,
    required this.description,
    required this.id,
    required this.dateTime,
    this.delta,
    int? color,
  }) : color = color ?? 0xFFB71C1C;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'dateTime': dateTime.toIso8601String(),
      'color': color,
      'delta': delta,
      'isFavorite': isFavorite,
    };
  }

  factory Note.fromJson(Map<String, dynamic> json) {
    return Note(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      dateTime: DateTime.parse(json['dateTime']),
      color: json['color'],
      delta: json['delta'],
      isFavorite: json['isFavorite'] ?? false,
    );
  }
}
