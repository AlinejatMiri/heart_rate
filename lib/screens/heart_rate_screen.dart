import 'dart:math';

import 'package:flutter/material.dart';

class HeartRateScreen extends StatelessWidget {
  const HeartRateScreen({super.key});

  int _generateRandomHeartRate() {
    Random random = Random();
    return random.nextInt(61) +
        60; // Returns 60-120 BPM (changed to 61 for 60-120 range)
  }

  @override
  Widget build(BuildContext context) {
    final heartRate = _generateRandomHeartRate();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Heart Rate Monitor'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.favorite, size: 100, color: Colors.red),
            const SizedBox(height: 20),
            Text(
              '$heartRate',
              style: const TextStyle(
                fontSize: 72,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
            const Text(
              'Beats Per Minute (BPM)',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.symmetric(horizontal: 40),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                _getHeartRateStatus(heartRate),
                style: TextStyle(
                  fontSize: 16,
                  color: _getStatusColor(heartRate),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                // Pass data using arguments (named route)
                Navigator.pushNamed(context, '/details', arguments: heartRate);
              },
              child: const Text('View Details'),
            ),
          ],
        ),
      ),
    );
  }

  String _getHeartRateStatus(int bpm) {
    if (bpm < 60) return 'Low Heart Rate';
    if (bpm > 100) return 'High Heart Rate';
    return 'Normal Heart Rate';
  }

  Color _getStatusColor(int bpm) {
    if (bpm < 60) return Colors.orange;
    if (bpm > 100) return Colors.orange;
    return Colors.green;
  }
}
