import 'package:flutter/foundation.dart';
import 'package:hive_ce/hive.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

import '../models/skill_post.dart';

/// The ONLY place that talks to the database (Hive CE).
/// Screens call these methods and never use Hive directly.
class SkillRepository {
  SkillRepository._();

  static const String _boxName = 'skill_posts';
  static late Box _box;
  static late ValueListenable<Box> _listenable;

  /// Call once from main() before runApp().
  static Future<void> init() async {
    await Hive.initFlutter();
    _box = await Hive.openBox(_boxName);
    _listenable = _box.listenable();
  }

  /// Screens listen to this and rebuild when the data changes.
  static ValueListenable<Box> get listenable => _listenable;

  /// READ: all posts, newest first.
  static List<SkillPost> getAll() {
    final posts = _box.keys
        .map((key) => SkillPost.fromMap(key as int, _box.get(key) as Map))
        .toList();
    posts.sort((a, b) => b.createdDate.compareTo(a.createdDate));
    return posts;
  }

  /// READ: one post, or null if it does not exist (for example after delete).
  static SkillPost? getById(int id) {
    final map = _box.get(id);
    if (map == null) return null;
    return SkillPost.fromMap(id, map as Map);
  }

  /// CREATE: saves a new post. Hive gives it a new number, which becomes
  /// its id. Returns the saved post (with the id).
  static Future<SkillPost> add(SkillPost draft) async {
    final key = await _box.add(draft.toMap());
    return draft.copyWith(id: key);
  }

  /// UPDATE: replaces the stored values of an existing post.
  static Future<void> update(SkillPost post) async {
    await _box.put(post.id, post.toMap());
  }

  /// DELETE: removes a post.
  static Future<void> delete(int id) async {
    await _box.delete(id);
  }
}
