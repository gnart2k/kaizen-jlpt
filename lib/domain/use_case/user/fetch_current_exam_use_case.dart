import 'package:injectable/injectable.dart';
import '../../../base/helper/result.dart';
import '../../../base/use_case/base_use_case.dart';
import '../../repo/user_repo.dart';

@injectable
class FetchCurrentExamUseCase extends BaseUseCase<String?, void> {
  final UserRepo _userRepo;

  FetchCurrentExamUseCase(this._userRepo);

  @override
  Future<Result<String?>> invoke(void params) {
    return _userRepo.fetchCurrentExam();
  }
}
