import 'package:flutter/material.dart';
import '../dummy_data.dart';

class CasesScreen extends StatelessWidget {
  const CasesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('حالاتي')),
        body: ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: myCases.length,
          itemBuilder: (context, i) {
            final c = myCases[i];
            final done = c.status == 'تم التشخيص';
            return Card(
              child: ListTile(
                leading: Icon(done ? Icons.check_circle : Icons.hourglass_top,
                    color: done ? Colors.green : Colors.orange),
                title: Text(c.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('${c.status}\n${c.diagnosis}\n${c.date}'),
                isThreeLine: true,
              ),
            );
          },
        ),
      ),
    );
  }
}