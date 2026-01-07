import '../models/alarm_model.dart';
import 'package:hive/hive.dart';

class AlarmRepository {
  final Box<AlarmModel> box = Hive.box<AlarmModel>('alarmsBox');

  List<AlarmModel> getAlarms() => box.values.toList();

  Future<void> addAlarm(AlarmModel alarm) async {
    await box.add(alarm); // Hive auto assigns key
  }

  Future<void> toggleAlarm(int hiveKey) async {
    final alarm = box.get(hiveKey);
    if (alarm != null) {
      alarm.isEnabled = !alarm.isEnabled;
      await alarm.save();
    }
  }

  Future<void> deleteAlarm(int hiveKey) async {
    final alarm = box.get(hiveKey);
    if (alarm != null) {
      await alarm.delete();
    }
  }
}
