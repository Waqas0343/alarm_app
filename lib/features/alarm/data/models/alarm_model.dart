import 'package:hive/hive.dart';


@HiveType(typeId: 0)
class AlarmModel extends HiveObject {
  @HiveField(0)
  int? id; // ✅ Make nullable for Hive auto keys

  @HiveField(1)
  final DateTime time;

  @HiveField(2)
  bool isEnabled;

  @HiveField(3)
  final String label;

  @HiveField(4)
  final List<int> repeatDays;

  @HiveField(5)
  final String? sound;

  @HiveField(6)
  final bool vibrate;

  AlarmModel({
    this.id, // ✅ optional
    required this.time,
    this.isEnabled = true,
    required this.label,
    this.repeatDays = const [],
    this.sound,
    this.vibrate = true,
  });
}
