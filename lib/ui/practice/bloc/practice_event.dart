import '../../../../base/bloc/base_bloc/base_event.dart';

abstract class PracticeEvent extends BaseEvent {}

class PracticeInitEvent extends PracticeEvent {
  @override
  List<Object?> get props => [];
}

class PracticeLevelChangedEvent extends PracticeEvent {
  final String level;
  PracticeLevelChangedEvent(this.level);

  @override
  List<Object?> get props => [level];
}

class PracticeCategoryChangedEvent extends PracticeEvent {
  final String category;
  PracticeCategoryChangedEvent(this.category);

  @override
  List<Object?> get props => [category];
}

class PracticeQuestionCountChangedEvent extends PracticeEvent {
  final int count;
  PracticeQuestionCountChangedEvent(this.count);

  @override
  List<Object?> get props => [count];
}

class PracticeStartedEvent extends PracticeEvent {
  @override
  List<Object?> get props => [];
}
