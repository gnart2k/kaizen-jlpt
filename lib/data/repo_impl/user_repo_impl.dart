import 'package:flutter_bloc_template/base/repo/base_repo.dart';
import 'package:flutter_bloc_template/domain/entity/user/exam_entity.dart';
import 'package:flutter_bloc_template/domain/entity/user/user_entity.dart';
import 'package:flutter_bloc_template/domain/repo/user_repo.dart';
import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../base/helper/result.dart';

@LazySingleton(as: UserRepo)
class UserRepoImpl extends BaseRepository implements UserRepo {
  UserRepoImpl();

  final BehaviorSubject<UserEntity> _profileStreamController = BehaviorSubject();

  @override
  Future<Result<UserEntity>> fetchProfile() {
    return handleStorageCall(
      Future(() {
        final authUser = Supabase.instance.client.auth.currentUser;
        if (authUser == null) throw Exception('User not logged in');
        final meta = authUser.userMetadata ?? {};
        // print('authUser ${authUser}');
        return UserEntity(
          id: authUser.id,
          fullName: (meta['full_name'] ?? meta['name'] ?? '').toString(),
          email: authUser.email ?? '',
          avatar: (meta['avatar_url'] ?? meta['picture'] ?? '').toString(),
          bio: '',
          phoneNumber: (meta['phone'] ?? '').toString(),
          birthday: DateTime.now(),
          location: '',
          role: '',
          examType: '',
        );
      }),
      mapper: (entity) {
        if (entity != null) _profileStreamController.add(entity);
        return entity!;
      },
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
  Future<Result<List<ExamEntity>>> fetchLanguageExams(String languageCode) async {
    final appId = await getAppId();
    return handleStorageCall(
      Supabase.instance.client
          .from('exams')
          .select()
          .eq('app_id', appId)
          .eq('language_code', languageCode),
      mapper: (resp) {
        final list = resp as List<dynamic>?;
        return list?.map((e) => ExamEntity(
          id: e['id']?.toString() ?? '',
          name: e['name']?.toString() ?? '',
          description: e['description']?.toString() ?? '',
          languageCode: e['language_code']?.toString() ?? '',
        )).toList() ?? [];
      },
    );
  }

  @override
  Future<Result<String?>> fetchCurrentExam() {
    return handleStorageCall(
      Supabase.instance.client
          .from('user_selected_exams')
          .select('exam_id, exams_id') // Select both possible ID columns
          .eq('user_id', Supabase.instance.client.auth.currentUser?.id ?? '')
          .maybeSingle(),
      mapper: (resp) {
        if (resp == null) return null;
        // Prefer exams_id (new FK), fallback to exam_id
        return (resp['exams_id'] ?? resp['exam_id']) as String?;
      },
    );
  }

  @override
  Stream<UserEntity> listenUserProfileStream() {
    return _profileStreamController.stream;
  }
}
