import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:taskhub/blocs/auth/auth_bloc.dart';
import 'package:taskhub/blocs/auth/auth_event.dart';
import 'package:taskhub/blocs/home/home_bloc.dart';
import 'package:taskhub/blocs/home/home_event.dart';
import 'package:taskhub/blocs/theme/theme_bloc.dart';
import 'package:taskhub/blocs/theme/theme_state.dart';
import 'package:taskhub/screens/auth_wrapper.dart';
import 'package:taskhub/services/task_service.dart';
import 'package:taskhub/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load();
  await Supabase.initialize(
    url: dotenv.env['SUPABASE_URL'] ?? '',
    anonKey: dotenv.env['SUPABASE_ANON_KEY'] ?? '',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(create: (_) => AuthBloc()..add(AppStarted())),
        BlocProvider<ThemeBloc>(create: (_) => ThemeBloc()),
        BlocProvider<HomeBloc>(
          create: (_) => HomeBloc(TaskService())..add(LoadTasks()),
        ),
      ],
      child: BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, state) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Task-Hub',
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: state.themeMode,
            home: const AuthWrapper(),
          );
        },
      ),
    );
  }
}
