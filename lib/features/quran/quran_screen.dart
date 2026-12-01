import 'package:flutter/material.dart';

class QuranScreen extends StatelessWidget {
  const QuranScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('القرآن الكريم'),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: 114,
        padding: const EdgeInsets.all(16),
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: const Color(0xFF0F766E).withOpacity(0.1),
                child: Text('${index + 1}', style: const TextStyle(color: Color(0xFF0F766E))),
              ),
              title: Text('سورة رقم ${index + 1}', style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text('مكية / مدنية • عدد الآيات: --'),
              trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
              onTap: () {},
            ),
          );
        },
      ),
    );
  }
}
