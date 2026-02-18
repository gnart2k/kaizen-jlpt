import 'package:flutter/material.dart';
import 'package:flutter_bloc_template/base/constants/ui/app_colors.dart';
import 'package:flutter_bloc_template/base/constants/ui/app_text_styles.dart';
import 'package:flutter_bloc_template/di/di.dart';
import 'package:flutter_bloc_template/domain/entity/user/language_exam_entity.dart';
import 'package:flutter_bloc_template/domain/use_case/user/fetch_language_exams_use_case.dart';
import 'package:flutter_bloc_template/domain/use_case/user/update_exam_use_case.dart';

class ExamSelectorWidget extends StatefulWidget {
  final String? currentExamId;
  final VoidCallback? onExamChanged;

  const ExamSelectorWidget({
    super.key,
    this.currentExamId,
    this.onExamChanged,
  });

  @override
  State<ExamSelectorWidget> createState() => _ExamSelectorWidgetState();
}

class _ExamSelectorWidgetState extends State<ExamSelectorWidget> {
  List<LanguageExamEntity> _exams = [];
  bool _isLoading = false;
  String? _selectedExamId;

  @override
  void initState() {
    super.initState();
    _selectedExamId = widget.currentExamId;
    _loadExams();
  }

  Future<void> _loadExams() async {
    setState(() => _isLoading = true);
    final result = await SL.get<FetchLanguageExamsUseCase>().invoke('ja');
    result.when(
      ok: (exams) {
        if (mounted) {
          setState(() {
            _exams = exams ?? [];
            _isLoading = false;
          });
        }
      },
      failure: (error) {
        if (mounted) {
          setState(() => _isLoading = false);
        }
      },
    );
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
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Select Exam',
                style: AppTextStyles.h4Bold,
              ),
              const SizedBox(height: 16),
              if (_isLoading)
                const Center(child: CircularProgressIndicator())
              else
                ..._exams.map((exam) {
                  final isSelected = exam.id == _selectedExamId;
                  return InkWell(
                    onTap: () => _changeExam(exam.id),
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
                                  color: isSelected ? AppColors.current.primary500 : null,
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
                            Icon(Icons.check_circle, color: AppColors.current.primary500)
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
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_exams.isEmpty && !_isLoading) {
      return const SizedBox.shrink();
    }

    final currentExam = _exams.firstWhere(
      (exam) => exam.id == _selectedExamId,
      orElse: () => _exams.isNotEmpty
          ? _exams.first
          : LanguageExamEntity(
              id: '',
              name: 'Select',
              description: '',
              languageCode: 'ja',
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
