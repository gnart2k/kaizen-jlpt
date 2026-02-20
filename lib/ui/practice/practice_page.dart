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
import 'package:flutter_bloc_template/navigation/router.gr.dart';
import 'package:flutter_bloc_template/ui/home/components/home_app_bar_widget.dart';
import 'package:flutter_bloc_template/ui/wrapper/desktop_wrapper.dart';
import 'package:gap/gap.dart';

import 'bloc/practice_bloc.dart';
import 'bloc/practice_event.dart';
import 'bloc/practice_state.dart';

@RoutePage()
class PracticePage extends StatefulWidget {
  const PracticePage({super.key});

  @override
  State<PracticePage> createState() => _PracticePageState();
}

class _PracticePageState extends FoundationState<PracticePage, PracticeBloc> {
  // Levels and categories are shown based on the user's selected exam.
  static const _questionCounts = [5, 10, 15, 20];

  @override
  void initState() {
    super.initState();
    bloc.add(PracticeInitEvent());
  }

  @override
  Widget buildPage(BuildContext context) {
    return CommonScaffold(
      backgroundColor: AppColors.current.scaffoldColor,
      appBar: const HomeAppBarWidget(),
      body: DesktopBodyWrapper(
        child: BlocBuilder<PracticeBloc, PracticeState>(
          builder: (context, state) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(Dimens.paddingHorizontalLarge),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Gap(8),
                  Text(
                    'Configure your practice session',
                    style: AppTextStyles.bodyLargeRegular
                        .copyWith(color: AppColors.current.greyscale600),
                  ),
                  const Gap(28),

                  // ── Level ──────────────────────────────────────────────────
                  _sectionLabel('Level'),
                  const Gap(12),
                  if (state.isLoading)
                    const Center(child: CircularProgressIndicator())
                  else if (state.levels.isEmpty)
                    const Text('No levels available.')
                  else
                    _chipGroup(
                      items: state.levels.map((e) => e.name).toList(),
                      selected: state.selectedLevel,
                      onTap: (v) => bloc.add(PracticeLevelChangedEvent(v)),
                    ),
                  const Gap(24),

                  // ── Category ───────────────────────────────────────────────
                  _sectionLabel('Category'),
                  const Gap(12),
                  if (state.isLoading)
                    const SizedBox.shrink() // Don't show double loaders
                  else if (state.categories.isEmpty)
                    const Text('No categories available.')
                  else
                    _chipGroup(
                      items: state.categories.map((e) => e.name).toList(),
                      selected: state.selectedCategory,
                      onTap: (v) => bloc.add(PracticeCategoryChangedEvent(v)),
                    ),
                  const Gap(24),

                  // ── Question count ─────────────────────────────────────────
                  _sectionLabel('Number of Questions'),
                  const Gap(12),
                  _chipGroup(
                    items: _questionCounts.map((e) => '$e').toList(),
                    selected: '${state.questionCount}',
                    onTap: (v) => bloc
                        .add(PracticeQuestionCountChangedEvent(int.parse(v))),
                  ),
                  const Gap(40),

                  // ── Start button ───────────────────────────────────────────
                  CommonButton(
                    title: 'Start Practice',
                    fullWidth: true,
                    enable: state.isConfigValid,
                    onPressed: () {
                      if (!state.isConfigValid) return;

                      final selectedLevelId = state.levels
                          .firstWhere((e) => e.name == state.selectedLevel)
                          .id;
                      final selectedCategoryId = state.categories
                          .firstWhere((e) => e.name == state.selectedCategory)
                          .id;

                      context.router.push(
                        PracticeSessionRoute(
                          level: selectedLevelId,
                          category: selectedCategoryId,
                          questionCount: state.questionCount,
                        ),
                      );
                    },
                  ),
                  const Gap(24),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _sectionLabel(String label) {
    return Text(label, style: AppTextStyles.h5Bold);
  }

  Widget _chipGroup({
    required List<String> items,
    required String selected,
    required ValueChanged<String> onTap,
  }) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: items.map((item) {
        final isSelected = item == selected;
        return GestureDetector(
          onTap: () => onTap(item),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.current.primary500
                  : AppColors.current.otherWhite,
              borderRadius: BorderRadius.circular(100),
              border: Border.all(
                color: isSelected
                    ? AppColors.current.primary500
                    : AppColors.current.greyscale300,
                width: 1.5,
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: AppColors.current.primary500.withOpacity(0.25),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      )
                    ]
                  : null,
            ),
            child: Text(
              item,
              style: AppTextStyles.bodyMediumBold.copyWith(
                color: isSelected
                    ? AppColors.current.otherWhite
                    : AppColors.current.greyscale700,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
