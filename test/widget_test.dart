import 'package:flutter_test/flutter_test.dart';

// ignore: avoid_relative_lib_imports
import '../lib/models/skill_post.dart';

void main() {
  test('A post with a session survives toMap and fromMap', () {
    final post = SkillPost(
      id: 3,
      name: 'Ali Ahmed',
      offeredSkill: 'Photoshop',
      wantedSkill: 'Web Development',
      description: 'Can teach beginners.',
      category: 'Design',
      createdDate: DateTime(2026, 12, 8),
      sessionDateTime: DateTime(2026, 12, 20, 16, 0),
    );

    final copy = SkillPost.fromMap(3, post.toMap());

    expect(copy.id, 3);
    expect(copy.name, 'Ali Ahmed');
    expect(copy.offeredSkill, 'Photoshop');
    expect(copy.wantedSkill, 'Web Development');
    expect(copy.category, 'Design');
    expect(copy.createdDate, DateTime(2026, 12, 8));
    expect(copy.sessionDateTime, DateTime(2026, 12, 20, 16, 0));
  });

  test('A post without a session keeps sessionDateTime null', () {
    final post = SkillPost(
      id: 1,
      name: 'Sara Khan',
      offeredSkill: 'Web Development',
      wantedSkill: 'Graphic Design',
      description: '',
      category: 'Programming',
      createdDate: DateTime(2026, 12, 7),
    );

    expect(SkillPost.fromMap(1, post.toMap()).sessionDateTime, isNull);
  });

  test('copyWith changes only the id', () {
    final post = SkillPost(
      id: 0,
      name: 'Noor Fatima',
      offeredSkill: 'Logo Design',
      wantedSkill: 'Digital Marketing',
      description: '',
      category: 'Design',
      createdDate: DateTime(2026, 12, 1),
    );

    final saved = post.copyWith(id: 7);
    expect(saved.id, 7);
    expect(saved.name, 'Noor Fatima');
  });
}
