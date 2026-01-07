import 'package:bloc/bloc.dart';
import 'alarm_event.dart';
import 'alarm_state.dart';
import '../data/repositories/alarm_repository.dart';

class AlarmBloc extends Bloc<AlarmEvent, AlarmState> {
  final AlarmRepository repository;

  AlarmBloc(this.repository) : super(AlarmInitial()) {
    on<LoadAlarms>((event, emit) async {
      emit(AlarmLoading());
      try {
        final alarms = repository.getAlarms();
        emit(AlarmLoaded(alarms));
      } catch (e) {
        emit(AlarmError(e.toString()));
      }
    });

    on<AddAlarm>((event, emit) async {
      await repository.addAlarm(event.alarm);
      add(LoadAlarms());
    });

    on<ToggleAlarm>((event, emit) async {
      await repository.toggleAlarm(event.id);
      add(LoadAlarms());
    });

    on<DeleteAlarm>((event, emit) async {
      await repository.deleteAlarm(event.id);
      add(LoadAlarms());
    });
  }
}
