import 'package:hive/hive.dart';
import 'alarm_model.dart';

class AlarmModelAdapter extends TypeAdapter<AlarmModel> {
  @override
  final int typeId = 0;

  @override
  AlarmModel read(BinaryReader reader) {
    return AlarmModel(
      id: reader.readBool() ? reader.readInt() : null, // ✅ handle nullable id
      time: DateTime.parse(reader.readString()), // parse DateTime
      isEnabled: reader.readBool(),
      label: reader.readString(),
      repeatDays: (reader.readList() as List).cast<int>(),
      sound: reader.readBool() ? reader.readString() : null, // ✅ handle nullable
      vibrate: reader.readBool(),
    );
  }

  @override
  void write(BinaryWriter writer, AlarmModel obj) {
    // write nullable id
    if (obj.id != null) {
      writer.writeBool(true);
      writer.writeInt(obj.id!);
    } else {
      writer.writeBool(false);
    }

    writer.writeString(obj.time.toIso8601String());
    writer.writeBool(obj.isEnabled);
    writer.writeString(obj.label);
    writer.writeList(obj.repeatDays);

    if (obj.sound != null) {
      writer.writeBool(true);
      writer.writeString(obj.sound!);
    } else {
      writer.writeBool(false);
    }

    writer.writeBool(obj.vibrate);
  }
}
