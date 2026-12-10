
import 'package:material_ui/material_ui.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:advanced_diary_app/services/auth_service.dart';
import 'package:advanced_diary_app/pages/login_page.dart';
import 'package:advanced_diary_app/app/app_shell.dart';

import 'package:advanced_diary_app/user_interface/themes_manager.dart';
import 'package:advanced_diary_app/user_interface/theme_controller.dart';

class DiaryApp extends StatelessWidget {
  const DiaryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AvailableThemes>(
      valueListenable: ThemeController.instance.currentTheme,
      builder: (context, selectedTheme, child) {
        return MaterialApp(
          title: 'My Diary App',
          debugShowCheckedModeBanner: false,
          theme: rebuildTheme(selectedTheme),
          home: StreamBuilder<User?>(
            stream: AuthService().authStateChanges,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Scaffold(
                  body: Center(
                    child: CircularProgressIndicator(),
                  ),
                );
              }

              if (snapshot.hasError) {
                return Scaffold(
                  body: Center(
                    child: Text(
                      'Authentication error: ${snapshot.error}',
                    ),
                  ),
                );
              }

              if (snapshot.data == null) {
                return const LoginPage();
              }

              return const AppShell();
            },
          ),
        );
      },
    );
  }
}
