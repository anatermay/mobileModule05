
import 'package:material_ui/material_ui.dart';

class CalendarPage extends StatelessWidget {
  const CalendarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.calendar_month_outlined, size: 64),
            SizedBox(height: 16),
            Text(
              'Calendar',
              style: TextStyle(fontSize: 24),
            ),
            SizedBox(height: 8),
            Text(
              'Your diary calendar will be available in MOBILE 5.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
