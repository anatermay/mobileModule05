
import 'package:material_ui/material_ui.dart';

class StatisticsPage extends StatelessWidget {
  const StatisticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.pie_chart_outline, size: 64),
            SizedBox(height: 16),
            Text(
              'Statistics',
              style: TextStyle(fontSize: 24),
            ),
            SizedBox(height: 8),
            Text(
              'Your feelings statistics will be available in MOBILE 5.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
