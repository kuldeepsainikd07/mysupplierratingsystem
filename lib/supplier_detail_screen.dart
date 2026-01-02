import 'package:flutter/material.dart';
import 'supplier_rating.dart';

class SupplierDetailScreen extends StatelessWidget {
  final SupplierRating supplier;

  const SupplierDetailScreen({super.key, required this.supplier});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(supplier.name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _infoCard(
              title: "Received",
              value: supplier.received,
              color: Colors.green,
            ),
            _infoCard(
              title: "Not Overdue",
              value: supplier.notOverdue,
              color: Colors.orange,
            ),
            _infoCard(
              title: "Overdue",
              value: supplier.overdue,
              color: Colors.red,
            ),
            const SizedBox(height: 20),
            Text(
              "Average Score: ${supplier.averageScore.toStringAsFixed(1)}",
              style: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoCard({
    required String title,
    required int value,
    required Color color,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(

          backgroundColor: color,
          child: Text(
            value.toString(),
            style: const TextStyle(color: Colors.white),
          ),
        ),
        title: Text(title,
            style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}
