import 'package:bloc/bloc.dart';
import '../data/models/alarm_model.dart';
import '../data/repositories/alarm_repository.dart';

class AlarmCubit extends Cubit<List<AlarmModel>> {
  final AlarmRepository repository;

  AlarmCubit(this.repository) : super([]) {
    loadAlarms();
  }

  void loadAlarms() {
    emit(repository.getAlarms());
  }

  void addAlarm(AlarmModel alarm) {
    repository.addAlarm(alarm);
    loadAlarms();
  }

  void toggleAlarm(int id) {
    repository.toggleAlarm(id);
    loadAlarms();
  }

  void deleteAlarm(int id) {
    repository.deleteAlarm(id);
    loadAlarms();
  }
}
