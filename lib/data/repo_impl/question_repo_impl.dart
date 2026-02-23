import 'package:flutter_bloc_template/base/helper/result.dart';
import 'package:flutter_bloc_template/base/repo/base_repo.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../domain/entity/question/answer_entity.dart';
import '../../domain/entity/question/question_entity.dart';
import '../../domain/repo/question_repo.dart';

@LazySingleton(as: QuestionRepo)
class QuestionRepoImpl extends BaseRepository implements QuestionRepo {
  @override
  Future<Result<List<QuestionEntity>>> fetchQuestions({
    required String levelId,
    required String categoryId,
    required int limit,
  }) async {
    final appId = await getAppId();
    return handleStorageCall(
      Supabase.instance.client
          .from('questions')
          .select('*, answer_choices(*)')
          .eq('app_id', appId)
          .eq('level_id', levelId)
          .eq('category_id', categoryId)
          .limit(limit),
      mapper: (resp) {
        final list = resp as List<dynamic>?;
        print('Questions response: $list'); // Debug log
        return list?.map((e) {
          final answersData = e['answer_choices'] as List<dynamic>?;
          final answers = answersData?.map((a) => AnswerEntity(
            id: a['id']?.toString() ?? '',
            content: a['content']?.toString() ?? '',
            isCorrect: a['is_correct'] as bool? ?? false,
            position: (a['position'] as num?)?.toInt(),
          )).toList() ?? [];

          return QuestionEntity(
            id: e['id']?.toString() ?? '',
            body: e['body']?.toString(),
            answers: answers,
          );
        }).toList() ?? [];
      },
    );
  }
}
