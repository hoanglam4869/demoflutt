class Hike {
  int? id;
  String name;
  String location;
  String date;
  String parking;
  double lengthKm;
  String difficulty;
  String? description;

  Hike({
    this.id,
    required this.name,
    required this.location,
    required this.date,
    required this.parking,
    required this.lengthKm,
    required this.difficulty,
    this.description,
  });

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'name': name,
      'location': location,
      'date': date,
      'parking': parking,
      'lengthKm': lengthKm,
      'difficulty': difficulty,
      'description': description,
    };
    if (id != null) map['id'] = id;
    return map;
  }

  factory Hike.fromMap(Map<String, dynamic> map) => Hike(
    id: map['id'],
    name: map['name'],
    location: map['location'],
    date: map['date'],
    parking: map['parking'],
    lengthKm: map['lengthKm'],
    difficulty: map['difficulty'],
    description: map['description'],
  );
}
