import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'core/di/injection.dart';
import 'core/theme/app_theme.dart';
import 'core/navigation/app_navigation.dart';
import 'core/navigation/routes.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/presentation/bloc/auth_event.dart';
// import 'features/auth/presentation/bloc/auth_state.dart';
// import 'features/auth/presentation/pages/login_page.dart';
// import 'features/auth/presentation/pages/onboarding_page.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  // Configure dependencies
  configureDependencies();
  
  runApp(const GymOrbitAdminApp());
}

class GymOrbitAdminApp extends StatelessWidget {
  const GymOrbitAdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(
          create: (context) => getIt<AuthBloc>()..add(CheckAuthStatusEvent()),
        ),
      ],
      child: MaterialApp(
        title: 'Gym Orbit Admin',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.light,
        // Skip auth - go directly to main navigation
        home: const AppNavigation(),
        onGenerateRoute: AppRoutes.generateRoute,
      ),
    );
  }
}

// Commented out auth wrapper - going directly to app
// class AuthWrapper extends StatelessWidget {
//   const AuthWrapper({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<AuthBloc, AuthState>(
//       builder: (context, state) {
//         if (state is AuthLoading) {
//           return const Scaffold(
//             body: Center(
//               child: CircularProgressIndicator(),
//             ),
//           );
//         } else if (state is FirstTimeLogin) {
//           return const OnboardingPage();
//         } else if (state is Authenticated || state is OnboardingCompleted) {
//           return const AppNavigation();
//         } else {
//           return const LoginPage();
//         }
//       },
//     );
//   }
// }