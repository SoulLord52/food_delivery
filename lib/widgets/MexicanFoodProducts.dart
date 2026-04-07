
class MexicanFood {
  String id;
  String title;
  String difficulty;
  String image;

  MexicanFood({
    required this.id,
    required this.title,
    required this.difficulty,
    required this.image,
  });

  factory MexicanFood.fromJson(Map<String, dynamic> json) => MexicanFood(
    id: json["id"],
    title: json["title"],
    difficulty: json["difficulty"],
    image: json["image"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "difficulty": difficulty,
    "image": image,
  };
}
