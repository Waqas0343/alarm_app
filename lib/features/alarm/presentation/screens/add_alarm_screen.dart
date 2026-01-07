import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/utils/time_utils.dart';
import '../../bloc/alarm_bloc.dart';
import '../../bloc/alarm_cubit.dart';
import '../../bloc/alarm_event.dart';
import '../../data/models/alarm_model.dart';

class AddAlarmScreen extends StatefulWidget {
  const AddAlarmScreen({super.key});

  @override
  State<AddAlarmScreen> createState() => _AddAlarmScreenState();
}

class _AddAlarmScreenState extends State<AddAlarmScreen> {
  TimeOfDay selectedTime = TimeOfDay.now();
  final TextEditingController labelController = TextEditingController();
  List<int> repeatDays = [];
  bool vibrate = true;

  final weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Alarm"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Time Picker
            Text("Alarm Time", style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            InkWell(
              onTap: pickTime,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  TimeUtils.formatTimeOfDay(selectedTime, context: context),
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Label
            Text("Label", style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            TextField(
              controller: labelController,
              decoration: const InputDecoration(
                hintText: "Morning Alarm",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),

            // Repeat Days
            Text("Repeat Days", style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: List.generate(weekdays.length, (index) {
                final selected = repeatDays.contains(index);
                return ChoiceChip(
                  label: Text(weekdays[index]),
                  selected: selected,
                  onSelected: (val) {
                    setState(() {
                      if (val) {
                        repeatDays.add(index);
                      } else {
                        repeatDays.remove(index);
                      }
                    });
                  },
                );
              }),
            ),
            const SizedBox(height: 24),

            // Vibrate
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Vibrate", style: TextStyle(fontSize: 18)),
                Switch(
                  value: vibrate,
                  onChanged: (val) => setState(() => vibrate = val),
                ),
              ],
            ),
            const SizedBox(height: 24),

            Center(
              child: ElevatedButton(
                onPressed: () {
                  final newAlarm = AlarmModel(
                    time: DateTime(0,0,0, selectedTime.hour, selectedTime.minute),
                    isEnabled: true,
                    label: labelController.text,
                    repeatDays: repeatDays,
                    vibrate: vibrate, id: null,
                  );

                  // Add to Hive using Cubit
                  context.read<AlarmCubit>().addAlarm(newAlarm);

                  Navigator.pop(context);
                },
                child: const Text("Save Alarm"),
              )

            ),
          ],
        ),
      ),
    );
  }

  Future<void> pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: selectedTime,
    );
    if (time != null) {
      setState(() => selectedTime = time);
    }
  }

  void saveAlarm() {
    final alarm = AlarmModel(
      id: DateTime.now().millisecondsSinceEpoch,
      time: TimeUtils.timeOfDayToDateTime(selectedTime),
      isEnabled: true,
      label: labelController.text.isEmpty ? "Alarm" : labelController.text,
      repeatDays: repeatDays,
      vibrate: vibrate,
      sound: null,
    );

    // Bloc add event
    context.read<AlarmBloc>().add(AddAlarm(alarm));

    // Go back
    Navigator.pop(context);
  }
}
