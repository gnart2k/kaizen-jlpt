import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_template/base/shared_view/foundation_state.dart';
import 'package:flutter_bloc_template/navigation/router.gr.dart';
import 'package:gap/gap.dart';

import '../../../../base/constants/ui/app_text_styles.dart';
import '../../../../base/constants/ui/dimens.dart';
import '../../../../base/shared_view/common_app_bar.dart';
import '../../../../base/shared_view/common_button.dart';
import '../../../../base/shared_view/common_scaffold.dart';
import '../../../../resource/generated/l10n.dart';
import 'bloc/choose_exam_bloc.dart';
import 'bloc/choose_exam_event.dart';
import 'bloc/choose_exam_state.dart';

@RoutePage()
class ChooseExamPage extends StatefulWidget {
  const ChooseExamPage({super.key});

  @override
  State<ChooseExamPage> createState() => _ChooseExamPageState();
}

class _ChooseExamPageState extends FoundationState<ChooseExamPage, ChooseExamBloc> {
  @override
  void initState() {
    super.initState();
    bloc.add(ChooseExamInitEvent());
  }

  @override
  Widget buildPage(BuildContext context) {
    return CommonScaffold(
      appBar: CommonAppBar(
        titleType: AppBarTitle.text,
        text: S.current.choose_exam,
      ),
      body: Padding(
        padding: const EdgeInsets.all(Dimens.paddingHorizontalLarge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              S.current.choose_exam_desc,
              style: AppTextStyles.bodyLargeRegular,
            ),
            const Gap(30),
            Expanded(
              child: BlocBuilder<ChooseExamBloc, ChooseExamState>(
                builder: (context, state) {
                  if (state.isLoading && state.exams.isEmpty) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  return ListView.builder(
                    itemCount: state.exams.length,
                    itemBuilder: (context, index) {
                      final exam = state.exams[index];
                      return _buildExamItem(exam.name, exam.id, state.selectedExam);
                    },
                  );
                },
              ),
            ),
            const Gap(20),
            BlocConsumer<ChooseExamBloc, ChooseExamState>(
              listener: (context, state) {
                if (state.isSuccess) {
                  context.router.replaceAll([const MainRoute()]);
                } else if (state.error != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(state.error.toString())),
                  );
                }
              },
              builder: (context, state) {
                return CommonButton(
                  title: S.current.next,
                  fullWidth: true,
                  enable: state.selectedExam.isNotEmpty && !state.isLoading,
                  onPressed: () {
                    bloc.add(ChooseExamSubmittedEvent());
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExamItem(String label, String value, String selectedValue) {
    final isSelected = value == selectedValue;
    return GestureDetector(
      onTap: () {
        bloc.add(ChooseExamChangedEvent(value));
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? Theme.of(context).primaryColor : Colors.grey.shade300,
            width: 2,
          ),
          color: isSelected ? Theme.of(context).primaryColor.withOpacity(0.05) : Colors.transparent,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: AppTextStyles.bodyLargeBold.copyWith(
                color: isSelected ? Theme.of(context).primaryColor : null,
              ),
            ),
            if (isSelected)
              Icon(Icons.check_circle, color: Theme.of(context).primaryColor)
            else
              const Icon(Icons.circle_outlined, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
