import 'package:flutter/material.dart';
import 'package:flutter_bloc_template/base/constants/ui/app_colors.dart';
import 'package:flutter_bloc_template/base/constants/ui/app_text_styles.dart';
import 'package:flutter_bloc_template/di/di.dart';
import 'package:flutter_bloc_template/domain/entity/user/exam_entity.dart';
import 'package:flutter_bloc_template/domain/use_case/user/fetch_current_exam_use_case.dart';
import 'package:flutter_bloc_template/domain/use_case/user/fetch_language_exams_use_case.dart';
import 'package:flutter_bloc_template/domain/use_case/user/update_exam_use_case.dart';

class ExamSelectorWidget extends StatefulWidget {
  final VoidCallback? onExamChanged;

  const ExamSelectorWidget({
    super.key,
    this.onExamChanged,
  });

  @override
  State<ExamSelectorWidget> createState() => _ExamSelectorWidgetState();
}

class _ExamSelectorWidgetState extends State<ExamSelectorWidget> {
  List<ExamEntity> _exams = [];
  bool _isLoading = true;
  String? _selectedExamId;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  /// Fetch both the exam list and the user's current selection in parallel.
  Future<void> _loadData() async {
    setState(() => _isLoading = true);

    final results = await Future.wait([
      SL.get<FetchLanguageExamsUseCase>().invoke('jp'),
      SL.get<FetchCurrentExamUseCase>().invoke(null),
    ]);

    if (!mounted) return;

    final examsResult = results[0];
    final currentExamResult = results[1];

    String? selectedId;
    List<ExamEntity> exams = [];

    examsResult.when(
      ok: (data) => exams = (data as List<ExamEntity>?) ?? [],
      failure: (_) {},
    );

    currentExamResult.when(
      ok: (data) => selectedId = data as String?,
      failure: (_) {},
    );

    setState(() {
      _exams = exams;
      _selectedExamId = selectedId;
      _isLoading = false;
    });
  }

  Future<void> _changeExam(String examId) async {
    final result = await SL.get<UpdateExamUseCase>().invoke(examId);
    result.when(
      ok: (_) {
        if (mounted) {
          setState(() => _selectedExamId = examId);
          widget.onExamChanged?.call();
          Navigator.of(context).pop();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Exam changed successfully')),
          );
        }
      },
      failure: (error) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Failed to change exam: $error')),
          );
        }
      },
    );
  }

  void _showExamSelector() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      // Use StatefulBuilder so the bottom sheet reflects selection changes live.
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) {
          return Container(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Select Exam', style: AppTextStyles.h4Bold),
                const SizedBox(height: 16),
                if (_isLoading)
                  const Center(child: CircularProgressIndicator())
                else
                  ..._exams.map((exam) {
                    final isSelected = exam.id == _selectedExamId;
                    return InkWell(
                      onTap: () async {
                        setSheetState(() => _selectedExamId = exam.id);
                        await _changeExam(exam.id);
                      },
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? AppColors.current.primary500
                                : Colors.grey.shade300,
                            width: 2,
                          ),
                          color: isSelected
                              ? AppColors.current.primary500.withOpacity(0.1)
                              : Colors.transparent,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  exam.name,
                                  style: AppTextStyles.bodyLargeBold.copyWith(
                                    color: isSelected
                                        ? AppColors.current.primary500
                                        : null,
                                  ),
                                ),
                                if (exam.description.isNotEmpty)
                                  Text(
                                    exam.description,
                                    style: AppTextStyles.bodySmallRegular,
                                  ),
                              ],
                            ),
                            if (isSelected)
                              Icon(Icons.check_circle,
                                  color: AppColors.current.primary500)
                            else
                              const Icon(Icons.circle_outlined,
                                  color: Colors.grey),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                const SizedBox(height: 16),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const SizedBox(
        width: 60,
        height: 28,
        child: Center(
          child: SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      );
    }

    if (_exams.isEmpty) return const SizedBox.shrink();

    final currentExam = _exams.firstWhere(
      (exam) => exam.id == _selectedExamId,
      orElse: () => ExamEntity(
        id: '',
        name: 'Select',
        description: '',
        languageCode: 'jp',
      ),
    );

    return GestureDetector(
      onTap: _showExamSelector,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.current.primary500.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.current.primary500, width: 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              currentExam.name,
              style: AppTextStyles.bodySmallBold.copyWith(
                color: AppColors.current.primary500,
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.keyboard_arrow_down,
              size: 16,
              color: AppColors.current.primary500,
            ),
          ],
        ),
      ),
    );
  }
}
