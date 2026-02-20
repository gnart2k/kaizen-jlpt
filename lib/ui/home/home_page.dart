import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_template/base/constants/ui/dimens.dart';
import 'package:flutter_bloc_template/base/shared_view/foundation_state.dart';
import 'package:flutter_bloc_template/base/shared_view/common_scaffold.dart';
import 'package:flutter_bloc_template/domain/entity/course/mentor_entity.dart';
import 'package:flutter_bloc_template/domain/entity/course/promote_entity.dart';
import 'package:flutter_bloc_template/navigation/router.gr.dart';
import 'package:flutter_bloc_template/ui/home/bloc/home_state.dart';
import 'package:flutter_bloc_template/ui/home/components/home_banner_slide_widget.dart';
import 'package:flutter_bloc_template/ui/home/components/home_most_popular_courses_widget.dart';
import 'package:flutter_bloc_template/ui/home/components/home_search_widget.dart';
import 'package:flutter_bloc_template/ui/home/components/home_top_mentors_widget.dart';
import 'package:flutter_bloc_template/ui/wrapper/desktop_wrapper.dart';
import 'package:gap/gap.dart';

import '../../domain/entity/course/category_entity.dart';
import 'bloc/home_bloc.dart';
import 'bloc/home_event.dart';
import 'components/home_app_bar_widget.dart';

@RoutePage()
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends FoundationState<HomePage, HomeBloc> {
  @override
  void initState() {
    super.initState();
    bloc.add(HomeDataRequestedEvent());
  }

  @override
  Widget buildPage(BuildContext context) {
    return CommonScaffold(
      appBar: const HomeAppBarWidget(),
      body: DesktopBodyWrapper(
        child: Text("main page"),
      ),
    );
  }
}
