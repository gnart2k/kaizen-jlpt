import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc_template/di/di.dart';
import 'package:flutter_bloc_template/domain/use_case/config/load_app_config_use_case.dart';
import 'package:flutter_bloc_template/navigation/middleware/auth_guard.dart';
import 'package:flutter_bloc_template/navigation/router.gr.dart';
import 'package:injectable/injectable.dart';

@AutoRouterConfig()
@lazySingleton
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(
          page: SplashRoute.page,
          initial: true,
          guards: [AuthGuard(SL.get<LoadAppConfigUseCase>())],
        ),
        AutoRoute(page: OnboardingRoute.page),
        AutoRoute(page: ChooseExamRoute.page),
        AutoRoute(page: MainRoute.page),
        AutoRoute(page: LetInRoute.page),
        AutoRoute(page: LoginRoute.page),
        AutoRoute(page: SignUpRoute.page),
        AutoRoute(
          initial: false,
          page: MainRoute.page,
          children: <AutoRoute>[
            AutoRoute(page: HomeRoute.page, initial: true),
            AutoRoute(page: PracticeRoute.page),
            AutoRoute(page: InboxRoute.page),
            AutoRoute(page: TransactionRoute.page),
            AutoRoute(page: ProfileRoute.page),
          ],
        ),
        AutoRoute(page: HomeSearchRoute.page),
        AutoRoute(page: CourseListRoute.page),
        AutoRoute(page: CourseDetailRoute.page),
        AutoRoute(page: LessonVideoPlayerRoute.page),
        AutoRoute(page: PracticeSessionRoute.page),

        // Profile
        AutoRoute(page: EditProfileRoute.page),
        AutoRoute(page: SettingLanguageRoute.page),
        AutoRoute(page: SettingNotificationRoute.page),
        AutoRoute(page: HelpCenterRoute.page),
        AutoRoute(page: SettingPaymentRoute.page),
      ];

  @override
  RouteType get defaultRouteType => const RouteType.adaptive();

  List<PageRouteInfo> tabRoutes = [
    const HomeRoute(),
    const PracticeRoute(),
    const InboxRoute(),
    const TransactionRoute(),
    const ProfileRoute(),
  ];
}
