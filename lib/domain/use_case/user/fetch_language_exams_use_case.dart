import 'package:injectable/injectable.dart';
import '../../../base/helper/result.dart';
import '../../../base/use_case/base_use_case.dart';
import '../../entity/user/language_exam_entity.dart';
import '../../repo/user_repo.dart';

@injectable
class FetchLanguageExamsUseCase extends BaseUseCase<List<LanguageExamEntity>, String> {
  final UserRepo _userRepo;

  FetchLanguageExamsUseCase(this._userRepo);

  @override
  Future<Result<List<LanguageExamEntity>>> invoke(String params) {
    return _userRepo.fetchLanguageExams(params);
  }
}
