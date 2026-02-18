import '../../../../base/bloc/base_bloc/base_event.dart';

abstract class ChooseExamEvent extends BaseEvent {}

class ChooseExamInitEvent extends ChooseExamEvent {
  @override
  List<Object?> get props => [];
}

class ChooseExamChangedEvent extends ChooseExamEvent {
  final String exam;
  ChooseExamChangedEvent(this.exam);

  @override
  List<Object?> get props => [exam];
}

class ChooseExamSubmittedEvent extends ChooseExamEvent {
  @override
  List<Object?> get props => [];
}
