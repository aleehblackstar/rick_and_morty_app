class CharacterModel {
  final int id;
  final String name;
  final String status;
  final String species;
  final String gender;
  final String imageUrl;
  final String origin;
  final String location;
  final int episodeCount;

  CharacterModel({
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.gender,
    required this.imageUrl,
    required this.origin,
    required this.location,
    required this.episodeCount,
  });

  factory CharacterModel.fromMap(Map<String, dynamic> map) {
    return CharacterModel(
      id: map['id'],
      name: map['name'],
      status: map['status'],
      species: map['species'],
      gender: map['gender'],
      imageUrl: map['image'],
      origin: map['origin']['name'],
      location: map['location']['name'],
      episodeCount: (map['episode'] as List).length,
    );
  }
}
