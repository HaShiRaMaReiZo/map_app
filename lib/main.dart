import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'bloc/auth_bloc.dart';
import 'bloc/map_bloc.dart';
import 'services/auth_service.dart';
import 'services/region_service.dart';
import 'screens/login_screen.dart';
import 'screens/map_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final authService = AuthService();
  final regionService = RegionService();

  runApp(
    MyApp(prefs: prefs, authService: authService, regionService: regionService),
  );
}

class MyApp extends StatelessWidget {
  final SharedPreferences prefs;
  final AuthService authService;
  final RegionService regionService;

  const MyApp({
    super.key,
    required this.prefs,
    required this.authService,
    required this.regionService,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(
          create: (context) =>
              AuthBloc(authService: authService, prefs: prefs)
                ..add(CheckLoginStatus()),
        ),
        BlocProvider<MapBloc>(
          create: (context) => MapBloc(regionService: regionService),
        ),
      ],
      child: MaterialApp(
        title: 'Map App',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1976D2)),
          useMaterial3: true,
        ),
        home: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            if (state is AuthSuccess) {
              return const MapScreen();
            } else {
              return const LoginScreen();
            }
          },
        ),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
