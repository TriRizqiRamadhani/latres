class Amiibo {
  final String head;
  final String tail;
  final String name;
  final String gameSeries;
  final String character;
  final String image;
  final String amiiboSeries;
  final String type;
  final Map<String, dynamic>? release;

  Amiibo({
    required this.head,
    required this.tail,
    required this.name,
    required this.gameSeries,
    required this.character,
    required this.image,
    required this.amiiboSeries,
    required this.type,
    this.release,
  });

  factory Amiibo.fromJson(Map<String, dynamic> json) {
    return Amiibo(
      head: json['head'] ?? '',
      tail: json['tail'] ?? '',
      name: json['name'] ?? '',
      gameSeries: json['gameSeries'] ?? '',
      character: json['character'] ?? '',
      image: json['image'] ?? '',
      amiiboSeries: json['amiiboSeries'] ?? '',
      type: json['type'] ?? '',
      release: json['release'] != null
          ? Map<String, dynamic>.from(json['release'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'head': head,
      'tail': tail,
      'name': name,
      'gameSeries': gameSeries,
      'character': character,
      'image': image,
      'amiiboSeries': amiiboSeries,
      'type': type,
      'release': release,
    };
  }

  String get id => '$head$tail';
}
