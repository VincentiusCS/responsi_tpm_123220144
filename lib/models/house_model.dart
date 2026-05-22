class HouseModel {
  final String house;
  final String founder;
  final String emoji;

  HouseModel({required this.house, required this.founder, required this.emoji});

  factory HouseModel.fromJson(Map<String, dynamic> json) => HouseModel(
        house: json['house'] ?? '',
        founder: json['founder'] ?? '',
        emoji: json['emoji'] ?? '',
      );

  Map<String, dynamic> toJson() =>
      {'house': house, 'founder': founder, 'emoji': emoji};

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HouseModel &&
          runtimeType == other.runtimeType &&
          house == other.house &&
          founder == other.founder &&
          emoji == other.emoji;

  @override
  int get hashCode => house.hashCode ^ founder.hashCode ^ emoji.hashCode;

  @override
  String toString() =>
      'HouseModel(house: $house, founder: $founder, emoji: $emoji)';
}
