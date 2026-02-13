import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc_template/domain/use_case/config/load_app_config_use_case.dart';
import 'package:flutter_bloc_template/navigation/router.gr.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthGuard extends AutoRouteGuard {
  AuthGuard(this._loadAppConfigUseCase);

  final LoadAppConfigUseCase _loadAppConfigUseCase;

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    final config = _loadAppConfigUseCase.invoke(null);
    final session = Supabase.instance.client.auth.currentSession;

    if (config.isFirstLaunchApp) {
      router.replaceAll([const OnboardingRoute()]);
    } else if (session == null) {
      router.replaceAll([const LoginRoute()]);
    } else {
      router.replaceAll([const MainRoute()]);
    }
  }
}
