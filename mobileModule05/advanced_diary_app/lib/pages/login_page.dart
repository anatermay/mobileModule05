
import 'package:material_ui/material_ui.dart';
import 'package:advanced_diary_app/services/auth_service.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final AuthService _authService = AuthService();

  bool _isLoading = false;

  Future<void> _signIn(Future<void> Function() signIn) async {
    setState(() {
      _isLoading = true;
    });

    try {
      await signIn();
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Login failed: $error'),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final typography = theme.textTheme;

    final ButtonStyle buttonStyle = ElevatedButton.styleFrom(
      backgroundColor: colors.primary,
      foregroundColor: colors.onPrimary,
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 16,
      ),
      textStyle: typography.labelLarge,
    );

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                'assets/logo.png',
                width: 120,
                height: 120,
                fit: BoxFit.contain,
              ),

              const SizedBox(height: 24),

              Text(
                'Login',
                style: typography.titleLarge,
              ),

              const SizedBox(height: 16),

              Text(
                'Welcome to My Diary',
                style: typography.headlineLarge,
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 32),

              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      style: buttonStyle,
                      onPressed: _isLoading
                          ? null
                          : () => _signIn(
                                () async {
                                  await _authService.signInWithGitHub();
                                },
                              ),
                      icon: const Icon(Icons.code),
                      label: const Text('GitHub'),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: ElevatedButton.icon(
                      style: buttonStyle,
                      onPressed: _isLoading
                          ? null
                          : () => _signIn(
                                () async {
                                  await _authService.signInWithGoogle();
                                },
                              ),
                      icon: const Text('G'),
                      label: const Text('Google'),
                    ),
                  ),
                ],
              ),

              if (_isLoading) ...[
                const SizedBox(height: 24),
                CircularProgressIndicator(
                  color: colors.primary,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
