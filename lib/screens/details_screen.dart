import 'package:flutter/material.dart';

class DetailsScreen extends StatelessWidget {
  final int heartRate;

  const DetailsScreen({super.key, required this.heartRate});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Heart Rate Details'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Text(
                      'Your Heart Rate',
                      style: TextStyle(fontSize: 20),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '$heartRate BPM',
                      style: const TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Analysis:',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(_getDetailedAnalysis(), style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 20),
            const Text(
              'Recommendations:',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(_getRecommendations()),
            const Spacer(),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamed(context, '/feedback');
              },
              icon: const Icon(Icons.feedback),
              label: const Text('Give Feedback'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getDetailedAnalysis() {
    if (heartRate < 60) {
      return '⚠️ Your heart rate is below normal range. '
          'This could be normal for athletes but consult a doctor if you feel dizzy or fatigued.';
    } else if (heartRate > 100) {
      return '⚠️ Your heart rate is above normal range. '
          'This might indicate stress, anxiety, or other conditions. Rest and monitor your symptoms.';
    } else {
      return '✅ Your heart rate is within normal range (60-100 BPM). '
          'Maintain a healthy lifestyle with regular exercise and balanced diet.';
    }
  }

  String _getRecommendations() {
    if (heartRate < 60) {
      return '• Stay hydrated\n• Avoid sudden position changes\n• Consult doctor if symptoms persist';
    } else if (heartRate > 100) {
      return '• Practice deep breathing\n• Reduce caffeine intake\n• Get adequate rest\n• Consult if persistent';
    } else {
      return '• Maintain regular exercise\n• Balanced diet\n• Stay hydrated\n• Regular checkups';
    }
  }
}
