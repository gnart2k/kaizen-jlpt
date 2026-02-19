
import 'package:flutter_bloc_template/base/helper/result.dart';
import '../entity/exam/exam_category_entity.dart';
import '../entity/exam/exam_level_entity.dart';

abstract class ExamRepo {
  Future<Result<List<ExamLevelEntity>>> fetchLevels(String examId);
  Future<Result<List<ExamCategoryEntity>>> fetchCategories(String examId);
}
