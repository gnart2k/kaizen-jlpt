import 'package:flutter_bloc_template/base/helper/result.dart';
import 'package:flutter_bloc_template/base/repo/base_repo.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../domain/entity/exam/exam_category_entity.dart';
import '../../domain/entity/exam/exam_level_entity.dart';
import '../../domain/repo/exam_repo.dart';

@LazySingleton(as: ExamRepo)
class ExamRepoImpl extends BaseRepository implements ExamRepo {
  @override
  Future<Result<List<ExamLevelEntity>>> fetchLevels(String examId) {
    return handleStorageCall(
      Supabase.instance.client
          .from('levels')
          .select()
          .eq('exam_id', examId)
          .order('ordinal', ascending: true),
      mapper: (resp) {
        final list = resp as List<dynamic>?;
        return list?.map((e) => ExamLevelEntity(
          id: e['id']?.toString() ?? '',
          name: e['name']?.toString() ?? '',
          slug: e['slug']?.toString() ?? '',
          ordinal: (e['ordinal'] as num?)?.toInt() ?? 0,
        )).toList() ?? [];
      },
    );
  }

  @override
  Future<Result<List<ExamCategoryEntity>>> fetchCategories(String examId) async {
    final appId = await getAppId();
    return handleStorageCall(
      Supabase.instance.client
          .from('categories')
          .select()
          .eq('app_id', appId)
          .eq('exam_id', examId)
          .order('position', ascending: true),
      mapper: (resp) {
         final list = resp as List<dynamic>?;
        return list?.map((e) => ExamCategoryEntity(
          id: e['id']?.toString() ?? '',
          name: e['name']?.toString() ?? '',
          parentId: e['parent_id']?.toString(),
        )).toList() ?? [];
      },
    );
  }
}
