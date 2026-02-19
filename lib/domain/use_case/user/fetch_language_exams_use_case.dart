import 'package:injectable/injectable.dart';
import '../../../base/helper/result.dart';
import '../../../base/use_case/base_use_case.dart';
import '../../entity/user/exam_entity.dart';
import '../../repo/user_repo.dart';

@injectable
class FetchLanguageExamsUseCase extends BaseUseCase<List<ExamEntity>, String> {
  final UserRepo _userRepo;

  FetchLanguageExamsUseCase(this._userRepo);

  @override
  Future<Result<List<ExamEntity>>> invoke(String params) {
    return _userRepo.fetchLanguageExams(params);
  }
}
