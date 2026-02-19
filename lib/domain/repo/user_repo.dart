import 'package:flutter_bloc_template/domain/entity/user/exam_entity.dart';
import 'package:flutter_bloc_template/domain/entity/user/user_entity.dart';

import '../../base/helper/result.dart';

abstract class UserRepo {
  Future<Result<UserEntity>> fetchProfile();

  Future<Result<bool>> updateExamType(String examType);

  Future<Result<List<ExamEntity>>> fetchLanguageExams(String languageCode);

  Future<Result<String?>> fetchCurrentExam();

  Stream<UserEntity> listenUserProfileStream();
}
