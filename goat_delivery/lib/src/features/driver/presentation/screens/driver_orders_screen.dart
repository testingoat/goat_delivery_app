import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DriverOrdersScreen extends StatelessWidget {
  const DriverOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF9800),
        title: const Text('Orders', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.black), onPressed: () => context.pop()),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.grey[900], borderRadius: BorderRadius.circular(16)),
              child: Column(
                children: [
                  Icon(Icons.delivery_dining, color: Colors.grey[600], size: 48),
                  const SizedBox(height: 16),
                  Text('No Active Orders', style: TextStyle(color: Colors.grey[400], fontSize: 16, fontWeight: FontWeight.w500)),
                  const SizedBox(height: 8),
                  Text('Go online to start receiving delivery orders', style: TextStyle(color: Colors.grey[600], fontSize: 14), textAlign: TextAlign.center),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text('Recent Orders', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ...List.generate(5, (i) => Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.grey[900], borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFFF9800).withOpacity(0.3))),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 50, height: 50,
                        decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFFFF9800), Color(0xFFE65100)]), borderRadius: BorderRadius.circular(25)),
                        child: const Icon(Icons.check_circle, color: Colors.black),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('ORD00${i+1}', style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                            Text('Customer ${i+1}', style: TextStyle(color: Colors.grey[400], fontSize: 14)),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('₹${120 + i*20}', style: const TextStyle(color: Color(0xFFFF9800), fontSize: 16, fontWeight: FontWeight.bold)),
                          Text('Delivered', style: TextStyle(color: Colors.grey[500], fontSize: 12)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(Icons.location_on, color: Colors.grey[500], size: 16),
                      const SizedBox(width: 4),
                      Expanded(child: Text('123 Main St, Downtown Area', style: TextStyle(color: Colors.grey[400], fontSize: 13))),
                      Text('${2.5 + i*0.5} km', style: TextStyle(color: Colors.grey[500], fontSize: 12)),
                    ],
                  ),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }
}
