import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_template/base/constants/ui/app_colors.dart';
import 'package:flutter_bloc_template/base/constants/ui/app_text_styles.dart';
import 'package:flutter_bloc_template/base/constants/ui/dimens.dart';
import 'package:flutter_bloc_template/base/shared_view/common_app_bar.dart';
import 'package:flutter_bloc_template/base/shared_view/common_button.dart';
import 'package:flutter_bloc_template/base/shared_view/common_scaffold.dart';
import 'package:flutter_bloc_template/base/shared_view/foundation_state.dart';
import 'package:flutter_bloc_template/ui/home/components/home_app_bar_widget.dart';
import 'package:flutter_bloc_template/ui/wrapper/desktop_wrapper.dart';
import 'package:gap/gap.dart';
import 'package:flutter_html/flutter_html.dart';

import 'bloc/practice_session_bloc.dart';
import 'bloc/practice_session_event.dart';
import 'bloc/practice_session_state.dart';

@RoutePage()
class PracticeSessionPage extends StatefulWidget {
  final String level;
  final String category;
  final int questionCount;

  const PracticeSessionPage({
    super.key,
    required this.level,
    required this.category,
    required this.questionCount,
  });

  @override
  State<PracticeSessionPage> createState() => _PracticeSessionPageState();
}

class _PracticeSessionPageState
    extends FoundationState<PracticeSessionPage, PracticeSessionBloc> {
  @override
  void initState() {
    super.initState();
    bloc.add(PracticeSessionStartedEvent(
      level: widget.level,
      category: widget.category,
      questionCount: widget.questionCount,
    ));
  }

  @override
  Widget buildPage(BuildContext context) {
    return BlocBuilder<PracticeSessionBloc, PracticeSessionState>(
      builder: (context, state) {
        if (state.status == PracticeSessionStatus.finished) {
          return _buildResultSummary(context, state);
        }
        if (state.status == PracticeSessionStatus.initial) {
          return CommonScaffold(
            appBar: CommonAppBar(
              text: 'Loading...',
              leadingIcon: LeadingIcon.back,
              onLeadingPressed: () => context.router.back(),
            ),
            body: const Center(child: CircularProgressIndicator()),
          );
        }
        if (state.questions.isEmpty) {
          return _buildNoQuestionsScreen(context);
        }
        return _buildSessionScaffold(context, state);
      },
    );
  }

  Widget _buildNoQuestionsScreen(BuildContext context) {
    return CommonScaffold(
      appBar: const HomeAppBarWidget(),
      body: DesktopBodyWrapper(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(Dimens.paddingHorizontalLarge),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.inbox_outlined,
                  size: 80,
                  color: AppColors.current.greyscale400,
                ),
                const Gap(24),
                Text(
                  'No questions found',
                  style: AppTextStyles.h5Bold,
                  textAlign: TextAlign.center,
                ),
                const Gap(12),
                Text(
                  'There are no questions available for the selected level and category. Please try different options.',
                  style: AppTextStyles.bodyLargeRegular.copyWith(
                    color: AppColors.current.greyscale600,
                  ),
                  textAlign: TextAlign.center,
                ),
                const Gap(32),
                CommonButton(
                  title: 'Go Back',
                  fullWidth: true,
                  onPressed: () => context.router.back(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ─── Session scaffold (answering + showingResult) ────────────────────────

  Widget _buildSessionScaffold(
      BuildContext context, PracticeSessionState state) {
    final question = state.currentQuestion;
    if (question == null) return const SizedBox.shrink();

    return CommonScaffold(
      appBar: const HomeAppBarWidget(),
      body: DesktopBodyWrapper(
        child: Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: Dimens.paddingHorizontalLarge),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Gap(8),
              // Progress bar
              _buildProgressBar(state),
              const Gap(24),
              // Question card
              _buildQuestionCard(question.question),
              const Gap(24),
              // Answer options
              Expanded(
                child: ListView.separated(
                  itemCount: question.options.length,
                  separatorBuilder: (_, __) => const Gap(12),
                  itemBuilder: (context, index) =>
                      _buildOptionTile(context, state, index, question),
                ),
              ),
              const Gap(16),
              // Action button
              _buildActionButton(context, state),
              const Gap(24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressBar(PracticeSessionState state) {
    final progress =
        (state.currentIndex + 1) / state.questions.length.clamp(1, 999);
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              onPressed: state.isFirstQuestion
                  ? null
                  : () => bloc.add(PracticePreviousQuestionEvent()),
              icon: Icon(
                Icons.arrow_back_ios_new,
                size: 20,
                color: state.isFirstQuestion
                    ? AppColors.current.greyscale400
                    : AppColors.current.primary500,
              ),
            ),
            IconButton(
              onPressed: state.isLastQuestion
                  ? null
                  : () => bloc.add(PracticeNextQuestionEvent()),
              icon: Icon(
                Icons.arrow_forward_ios,
                size: 20,
                color: state.isLastQuestion
                    ? AppColors.current.greyscale400
                    : AppColors.current.primary500,
              ),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: Column(
                children: [
                  Text(
                    'Question ${state.currentIndex + 1} of ${state.questions.length}',
                    style: AppTextStyles.bodyMediumBold
                        .copyWith(color: AppColors.current.greyscale600),
                  ),
                  const Gap(8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(100),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 8,
                      backgroundColor: AppColors.current.greyscale200,
                      valueColor: AlwaysStoppedAnimation<Color>(
                          AppColors.current.primary500),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQuestionCard(String question) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.current.otherWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Html(
        data: question.replaceAll('\\n', '<br>').replaceAll('\n', '<br>'),
        style: {
          "body": Style(
            margin: Margins.zero,
            padding: HtmlPaddings.zero,
            textAlign: TextAlign.center,
            fontSize: FontSize(18),
            fontWeight: FontWeight.bold,
          ),
        },
      ),
    );
  }

  Widget _buildOptionTile(
    BuildContext context,
    PracticeSessionState state,
    int index,
    PracticeQuestion question,
  ) {
    final isSelected = state.selectedAnswerIndex == index;
    final isSubmitted = state.status == PracticeSessionStatus.showingResult;
    final isCorrect = index == question.correctIndex;

    Color borderColor = AppColors.current.greyscale300;
    Color bgColor = Colors.transparent;
    Color textColor = AppColors.current.greyscale900;

    if (isSubmitted) {
      if (isCorrect) {
        borderColor = AppColors.current.success;
        bgColor = AppColors.current.success.withOpacity(0.1);
        textColor = AppColors.current.success;
      } else if (isSelected && !isCorrect) {
        borderColor = AppColors.current.error;
        bgColor = AppColors.current.error.withOpacity(0.1);
        textColor = AppColors.current.error;
      }
    } else if (isSelected) {
      borderColor = AppColors.current.primary500;
      bgColor = AppColors.current.primary500.withOpacity(0.08);
      textColor = AppColors.current.primary500;
    }

    return GestureDetector(
      onTap: isSubmitted
          ? null
          : () => bloc.add(PracticeAnswerSelectedEvent(index)),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor, width: 2),
        ),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected || (isSubmitted && isCorrect)
                    ? borderColor
                    : AppColors.current.greyscale100,
              ),
              child: Center(
                child: Text(
                  String.fromCharCode(65 + index), // A, B, C, D
                  style: AppTextStyles.bodySmallBold.copyWith(
                    color: isSelected || (isSubmitted && isCorrect)
                        ? AppColors.current.otherWhite
                        : AppColors.current.greyscale600,
                  ),
                ),
              ),
            ),
            const Gap(12),
            Expanded(
              child: Html(
                data: question.options[index]
                    .replaceAll('\\n', '<br>')
                    .replaceAll('\n', '<br>'),
                style: {
                  "body": Style(
                    margin: Margins.zero,
                    padding: HtmlPaddings.zero,
                    fontSize: FontSize(16),
                    color: textColor,
                  ),
                },
              ),
            ),
            if (isSubmitted && isCorrect)
              Icon(Icons.check_circle, color: AppColors.current.success),
            if (isSubmitted && isSelected && !isCorrect)
              Icon(Icons.cancel, color: AppColors.current.error),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(BuildContext context, PracticeSessionState state) {
    final isSubmitted = state.status == PracticeSessionStatus.showingResult;

    if (isSubmitted) {
      return CommonButton(
        title: state.isLastQuestion ? 'Finish Session' : 'Next Question',
        fullWidth: true,
        onPressed: () {
          if (state.isLastQuestion) {
            bloc.add(PracticeSessionEndedEvent());
          } else {
            bloc.add(PracticeNextQuestionEvent());
          }
        },
      );
    }

    return CommonButton(
      title: 'Submit Answer',
      fullWidth: true,
      enable: state.selectedAnswerIndex != null,
      onPressed: () => bloc.add(PracticeAnswerSubmittedEvent()),
    );
  }

  // ─── Result summary ───────────────────────────────────────────────────────

  Widget _buildResultSummary(BuildContext context, PracticeSessionState state) {
    final total = state.questions.length;
    final correct = state.correctCount;
    final pct = total > 0 ? (correct / total * 100).round() : 0;

    return CommonScaffold(
      appBar: CommonAppBar(
        text: 'Session Complete',
        leadingIcon: LeadingIcon.back,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: Dimens.paddingHorizontalLarge),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: AppColors.current.gradientBlue,
              ),
              child: Center(
                child: Text(
                  '$pct%',
                  style: AppTextStyles.h2Bold
                      .copyWith(color: AppColors.current.otherWhite),
                ),
              ),
            ),
            const Gap(32),
            Text('Great job! 🎉', style: AppTextStyles.h3Bold),
            const Gap(8),
            Text(
              'You answered $correct out of $total questions correctly.',
              style: AppTextStyles.bodyLargeRegular,
              textAlign: TextAlign.center,
            ),
            const Gap(48),
            CommonButton(
              title: 'Back to Practice',
              fullWidth: true,
              onPressed: () => AutoRouter.of(context).back(),
            ),
          ],
        ),
      ),
    );
  }
}
