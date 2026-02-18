import 'package:flutter_bloc_template/base/repo/base_repo.dart';
import 'package:flutter_bloc_template/data/data_source/remote/service/user_service.dart';
import 'package:flutter_bloc_template/domain/entity/user/user_entity.dart';
import 'package:flutter_bloc_template/domain/repo/user_repo.dart';
import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';

import '../../base/helper/result.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../mapper/user/user_mapper.dart';
import '../../domain/entity/user/language_exam_entity.dart';

@LazySingleton(as: UserRepo)
class UserRepoImpl extends BaseRepository implements UserRepo {
  final UserService _userService;

  UserRepoImpl(this._userService);

  final BehaviorSubject<UserEntity> _profileStreamController = BehaviorSubject();

  @override
  Future<Result<UserEntity>> fetchProfile() {
    return handleApiCall(
      _userService.fetchProfile(),
      mapper: (resp) => UserMapper.mapToEntity(resp?.data),
      saveResult: (data) {
        _profileStreamController.add(data);
      }
    );
  }

  @override
  Future<Result<bool>> updateExamType(String examType) {
    return handleStorageCall(
      Supabase.instance.client
          .rpc('set_user_exam', params: {'p_exam_id': examType})
          .then((value) => true),
      mapper: (resp) => resp ?? false,
    );
  }

  @override
  Future<Result<List<LanguageExamEntity>>> fetchLanguageExams(String languageCode) {
    return handleStorageCall(
      Supabase.instance.client
          .from('language_exams')
          .select()
          .eq('language_code', languageCode),
      mapper: (resp) {
        final list = resp as List<dynamic>?;
        return list?.map((e) => LanguageExamEntity(
          id: e['id'],
          name: e['name'],
          description: e['description'] ?? '',
          languageCode: e['language_code'],
        )).toList() ?? [];
      },
    );
  }

  @override
  Future<Result<String?>> fetchCurrentExam() {
    return handleStorageCall(
      Supabase.instance.client
          .from('user_selected_exams')
          .select('exam_id')
          .eq('user_id', Supabase.instance.client.auth.currentUser?.id ?? '')
          .maybeSingle(),
      mapper: (resp) {
        if (resp == null) return null;
        return resp['exam_id'] as String?;
      },
    );
  }

  @override
  Stream<UserEntity> listenUserProfileStream() {
    return _profileStreamController.stream;
  }
}
