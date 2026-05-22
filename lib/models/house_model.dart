class HouseModel {
  final int index;
  final String house;
  final String emoji;
  final String founder;

  HouseModel({
    required this.index,
    required this.house,
    required this.emoji,
    required this.founder,
  });

  factory HouseModel.fromJson(Map<String, dynamic> json) {
    return HouseModel(
      index: json['index'] ?? 0,
      house: json['house'] ?? '',
      emoji: json['emoji'] ?? '',
      founder: json['founder'] ?? '',
    );
  }
}
