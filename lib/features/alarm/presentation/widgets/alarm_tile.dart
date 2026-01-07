import 'package:flutter/material.dart';
import '../../../../core/theme/utils/time_utils.dart';
import '../../data/models/alarm_model.dart';

class AlarmTitleWidget extends StatelessWidget {
  final AlarmModel alarm;
  final bool showRepeatDays;

  const AlarmTitleWidget({
    super.key,
    required this.alarm,
    this.showRepeatDays = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          TimeUtils.formatDateTime(alarm.time),
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Flexible(
              child: Text(
                alarm.label,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (showRepeatDays && alarm.repeatDays.isNotEmpty) ...[
              const SizedBox(width: 6),
              Text(
                "• ${TimeUtils.formatRepeatDays(alarm.repeatDays).join(', ')}",
                style: const TextStyle(fontSize: 14, color: Colors.grey),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
