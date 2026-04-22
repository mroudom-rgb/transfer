import 'package:flutter/material.dart';
import '/services/db_service.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final db = DbService(); // Calling your service
    final transactions = db.getHistory();

    return Scaffold(
      appBar: AppBar(title: const Text("Transaction History")),
      body: ListView.builder(
        itemCount: transactions.length,
        itemBuilder: (context, index) {
          return Card(
            color: Colors.white10,
            child: ListTile(
              leading: const Icon(Icons.receipt, color: Colors.amber),
              title: Text(
                transactions[index],
                style: const TextStyle(color: Colors.white),
              ),
              subtitle: const Text(
                "Today, 10:30 AM",
                style: TextStyle(color: Colors.grey),
              ),
            ),
          );
        },
      ),
    );
  }
}
