import 'package:hive/hive.dart';

part 'spell_model.g.dart';

@HiveType(typeId: 0)
class SpellModel extends HiveObject {
  @HiveField(0)
  final int index;

  @HiveField(1)
  final String spell;

  @HiveField(2)
  final String use;

  @HiveField(3)
  final String image;

  SpellModel({
    required this.index,
    required this.spell,
    required this.use,
    required this.image,
  });

  factory SpellModel.fromJson(Map<String, dynamic> json) {
    return SpellModel(
      index: json['index'] ?? 0,
      spell: json['spell'] ?? '',
      use: json['use'] ?? '',
      image: json['image'] ?? '',
    );
  }
}
