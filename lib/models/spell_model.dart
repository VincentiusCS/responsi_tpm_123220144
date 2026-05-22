class SpellModel {
  final String spell;
  final String use;

  SpellModel({required this.spell, required this.use});

  factory SpellModel.fromJson(Map<String, dynamic> json) =>
      SpellModel(spell: json['spell'] ?? '', use: json['use'] ?? '');

  Map<String, dynamic> toJson() => {'spell': spell, 'use': use};

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SpellModel &&
          runtimeType == other.runtimeType &&
          spell == other.spell &&
          use == other.use;

  @override
  int get hashCode => spell.hashCode ^ use.hashCode;

  @override
  String toString() => 'SpellModel(spell: $spell, use: $use)';
}
