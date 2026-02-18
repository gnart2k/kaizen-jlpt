import 'package:injectable/injectable.dart';
import '../../../base/helper/result.dart';
import '../../../base/use_case/base_use_case.dart';
import '../../repo/user_repo.dart';

@injectable
class UpdateExamUseCase extends BaseUseCase<bool, String> {
  final UserRepo _userRepo;

  UpdateExamUseCase(this._userRepo);

  @override
  Future<Result<bool>> invoke(String params) {
    return _userRepo.updateExamType(params);
  }
}
