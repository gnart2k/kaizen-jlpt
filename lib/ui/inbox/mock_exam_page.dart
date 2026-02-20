import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../base/constants/ui/app_colors.dart';
import '../../base/shared_view/common_app_bar.dart';
import '../../base/shared_view/common_scaffold.dart';

@RoutePage()
class MockExamPage extends StatefulWidget {
  const MockExamPage({super.key});

  @override
  State<MockExamPage> createState() => _MockExamPageState();
}

class _MockExamPageState extends State<MockExamPage> {
  @override
  Widget build(BuildContext context) {
    return CommonScaffold(
      appBar: CommonAppBar(
        text: 'Mock Exam',
        automaticallyImplyLeading: false,
        leadingWidth: 0,
        leadingIcon: LeadingIcon.none,
        centerTitle: false,
      ),
      body: const Center(
        child: Text('Mock Exam Screen'),
      ),
    );
  }
}
