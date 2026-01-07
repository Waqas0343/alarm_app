import 'package:equatable/equatable.dart';
import '../data/models/alarm_model.dart';

abstract class AlarmEvent extends Equatable {
  const AlarmEvent();

  @override
  List<Object?> get props => [];
}

class LoadAlarms extends AlarmEvent {}

class AddAlarm extends AlarmEvent {
  final AlarmModel alarm;
  const AddAlarm(this.alarm);

  @override
  List<Object?> get props => [alarm];
}

class ToggleAlarm extends AlarmEvent {
  final int id;
  const ToggleAlarm(this.id);

  @override
  List<Object?> get props => [id];
}

class DeleteAlarm extends AlarmEvent {
  final int id;
  const DeleteAlarm(this.id);

  @override
  List<Object?> get props => [id];
}
