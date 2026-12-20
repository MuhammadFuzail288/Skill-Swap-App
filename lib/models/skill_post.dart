/// One skill-exchange post. It is stored in the Hive box `skill_posts`
/// (see data/skill_repository.dart).
class SkillPost {
  final int id;
  final String name;
  final String offeredSkill;
  final String wantedSkill;
  final String description;
  final String category;
  final DateTime createdDate;
  final DateTime? sessionDateTime;

  const SkillPost({
    required this.id,
    required this.name,
    required this.offeredSkill,
    required this.wantedSkill,
    required this.description,
    required this.category,
    required this.createdDate,
    this.sessionDateTime,
  });

  /// Same post with a different id (used after the database gives the id).
  SkillPost copyWith({int? id}) {
    return SkillPost(
      id: id ?? this.id,
      name: name,
      offeredSkill: offeredSkill,
      wantedSkill: wantedSkill,
      description: description,
      category: category,
      createdDate: createdDate,
      sessionDateTime: sessionDateTime,
    );
  }

  /// Converts the post into a simple map that Hive can store.
  /// The id is not saved here because it is the Hive key.
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'offeredSkill': offeredSkill,
      'wantedSkill': wantedSkill,
      'description': description,
      'category': category,
      'createdDate': createdDate.millisecondsSinceEpoch,
      'sessionDateTime': sessionDateTime?.millisecondsSinceEpoch,
    };
  }

  /// Rebuilds a post from the map stored in Hive.
  factory SkillPost.fromMap(int id, Map map) {
    final session = map['sessionDateTime'];
    return SkillPost(
      id: id,
      name: map['name'] as String,
      offeredSkill: map['offeredSkill'] as String,
      wantedSkill: map['wantedSkill'] as String,
      description: map['description'] as String,
      category: map['category'] as String,
      createdDate: DateTime.fromMillisecondsSinceEpoch(
        map['createdDate'] as int,
      ),
      sessionDateTime: session == null
          ? null
          : DateTime.fromMillisecondsSinceEpoch(session as int),
    );
  }
}
