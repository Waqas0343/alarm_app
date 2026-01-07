import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/utils/time_utils.dart';
import '../../bloc/alarm_cubit.dart';
import '../../data/models/alarm_model.dart';
import 'add_alarm_screen.dart';

class AlarmListScreen extends StatelessWidget {
  const AlarmListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final alarmCubit = context.read<AlarmCubit>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Alarms"),
      ),
      body: BlocBuilder<AlarmCubit, List<AlarmModel>>(
        builder: (context, alarms) {
          if (alarms.isEmpty) {
            return const Center(child: Text("No alarms yet"));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: alarms.length,
            itemBuilder: (context, index) {
              final alarm = alarms[index];
              return AlarmTile(alarm: alarm);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navigate to Add Alarm Screen
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddAlarmScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}



class AlarmTile extends StatelessWidget {
  final AlarmModel alarm;
  const AlarmTile({super.key, required this.alarm});

  @override
  Widget build(BuildContext context) {
    final alarmCubit = context.read<AlarmCubit>();

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        title: Text(
          TimeUtils.formatDateTime(alarm.time),
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          alarm.label +
              (alarm.repeatDays.isNotEmpty
                  ? " • ${TimeUtils.formatRepeatDays(alarm.repeatDays).join(', ')}"
                  : ""),
          style: const TextStyle(fontSize: 16),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Toggle Alarm ON/OFF
            Switch(
              value: alarm.isEnabled,
              onChanged: (_) {
                // Use Hive key instead of id
                alarmCubit.toggleAlarm(alarm.key);
              },
            ),
            // Delete Alarm
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                alarmCubit.deleteAlarm(alarm.key);
              },
            ),
          ],
        ),
      ),
    );
  }
}


