import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'core/theme/app_theme.dart';
import 'features/alarm/bloc/alarm_cubit.dart';
import 'features/alarm/data/models/alarm_adapter_model.dart';
import 'features/alarm/data/models/alarm_model.dart';
import 'features/alarm/data/repositories/alarm_repository.dart';
import 'features/alarm/presentation/screens/alarm_list_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(AlarmModelAdapter());
  await Hive.openBox<AlarmModel>('alarmsBox');

  runApp(
    BlocProvider(
      create: (_) => AlarmCubit(AlarmRepository()),
      child: const MyApp(),
    ),
  );
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Samsung Alarm',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      home:  AlarmListScreen(),
    );
  }
}
