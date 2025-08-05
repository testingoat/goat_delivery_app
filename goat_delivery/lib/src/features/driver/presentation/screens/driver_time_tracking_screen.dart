import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DriverTimeTrackingScreen extends StatelessWidget {
  const DriverTimeTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF9800),
        title: const Text('Time Tracking', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.black), onPressed: () => context.pop()),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(child: _buildTimeCard('Today', '6h 24m', Icons.today)),
                const SizedBox(width: 12),
                Expanded(child: _buildTimeCard('This Week', '42h 15m', Icons.date_range)),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: _buildTimeCard('This Month', '180h 30m', Icons.calendar_today)),
                const SizedBox(width: 12),
                Expanded(child: _buildTimeCard('Average', '7h 12m', Icons.access_time)),
              ],
            ),
            const SizedBox(height: 24),
            const Text('Recent Sessions', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ...List.generate(7, (i) => Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.grey[900], borderRadius: BorderRadius.circular(12)),
              child: Row(
                children: [
                  Container(
                    width: 50, height: 50,
                    decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFFFF9800), Color(0xFFE65100)]), borderRadius: BorderRadius.circular(25)),
                    child: const Icon(Icons.access_time, color: Colors.black),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${DateTime.now().subtract(Duration(days: i)).day}/${DateTime.now().month}/${DateTime.now().year}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        Text('Online session', style: TextStyle(color: Colors.grey[400])),
                      ],
                    ),
                  ),
                  Text('${8-i}h ${30+i*5}m', style: const TextStyle(color: Color(0xFFFF9800), fontWeight: FontWeight.bold)),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeCard(String title, String time, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFFFF9800), Color(0xFFE65100)]),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.black, size: 24),
          const SizedBox(height: 8),
          Text(time, style: const TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold)),
          Text(title, style: TextStyle(color: Colors.black.withOpacity(0.7), fontSize: 12)),
        ],
      ),
    );
  }
}
