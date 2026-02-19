import 'package:flutter_bloc_template/base/helper/result.dart';
import '../entity/question/question_entity.dart';

abstract class QuestionRepo {
  Future<Result<List<QuestionEntity>>> fetchQuestions({
    required String levelId,
    required String categoryId,
    required int limit,
  });
}
