import 'package:flutter/material.dart';
import 'upload_screen.dart';
import 'doctors_screen.dart';
import 'cases_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('دكتور أسنان أونلاين')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('أهلاً بيك 👋', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              const Text('صوّر سنانك واحصل على تشخيص من دكتور متخصص'),
              const SizedBox(height: 24),
              _tile(context, Icons.camera_alt, 'ارفع صورة لسنانك', 'ابعت صورة وشرح المشكلة', const UploadScreen()),
              _tile(context, Icons.medical_services, 'الدكاترة المتخصصين', 'شوف الدكاترة وأسعارهم واحجز', const DoctorsScreen()),
              _tile(context, Icons.folder_open, 'حالاتي', 'متابعة التشخيصات اللي طلبتها', const CasesScreen()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tile(BuildContext context, IconData icon, String title, String sub, Widget page) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, size: 36, color: Colors.teal),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(sub),
        trailing: const Icon(Icons.chevron_left),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => page)),
      ),
    );
  }
}