
import 'package:material_ui/material_ui.dart';

import 'package:advanced_diary_app/models/diary_entry.dart';
import 'package:advanced_diary_app/repositories/diary_repository.dart';
import 'package:advanced_diary_app/services/auth_service.dart';

class EntryEditorPage extends StatefulWidget {
  const EntryEditorPage({super.key});

  @override
  State<EntryEditorPage> createState() => _EntryEditorPageState();
}

class _EntryEditorPageState extends State<EntryEditorPage> {
  final _formKey = GlobalKey<FormState>();

  final _titleController = TextEditingController();
  final _contentController = TextEditingController();

  final DiaryRepository _repository = DiaryRepository();
  final AuthService _authService = AuthService();

  String? _selectedFeeling;
  bool _isSaving = false;

  final List<String> _feelings = [
    'Happy',
    'Sad',
    'Angry',
    'Anxious',
    'Calm',
    'Excited',
    'Tired',
    'Grateful',
    'Other',
  ];

  Future<void> _saveEntry() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final user = _authService.currentUser;

    if (user == null || user.email == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('You must be logged in to save an entry.'),
        ),
      );
      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      final entry = DiaryEntry(
        id: '',
        email: user.email!,
        date: DateTime.now(),
        title: _titleController.text.trim(),
        feeling: _selectedFeeling!,
        content: _contentController.text.trim(),
      );

      await _repository.createEntry(user.uid, entry);

      if (!mounted) return;

      Navigator.pop(context, true);
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not save entry: $error'),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final typography = theme.textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'New diary entry',
          style: typography.titleLarge,
        ),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  hintText: 'Give your day a title',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a title.';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              DropdownButtonFormField<String>(
                initialValue: _selectedFeeling,
                decoration: const InputDecoration(
                  labelText: 'How are you feeling?',
                  border: OutlineInputBorder(),
                ),
                items: _feelings.map((feeling) {
                  return DropdownMenuItem(
                    value: feeling,
                    child: Text(feeling),
                  );
                }).toList(),
                onChanged: _isSaving
                    ? null
                    : (value) {
                        setState(() {
                          _selectedFeeling = value;
                        });
                      },
                validator: (value) {
                  if (value == null) {
                    return 'Please select your feeling.';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: _contentController,
                maxLines: 10,
                minLines: 5,
                decoration: const InputDecoration(
                  labelText: 'Your diary',
                  hintText: 'Write about your day...',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please write something.';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 28),

              ElevatedButton.icon(
                onPressed: _isSaving ? null : _saveEntry,
                icon: _isSaving
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      )
                    : const Icon(Icons.save),
                label: Text(
                  _isSaving ? 'Saving...' : 'Save entry',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
