import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CVScreen(),
    );
  }
}

class CVScreen extends StatelessWidget {
  const CVScreen({super.key});

  // Helper function to build contact rows
  Widget _buildContactRow({required String title, required String value}) {
    return Container(
      color: Colors.black,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text(title, style: const TextStyle(color: Colors.white, fontSize: 16)),
          Text(value, style: const TextStyle(color: Colors.white70, fontSize: 16)),
        ],
      ),
    );
  }

  // Helper function to build list sections (Skills, Education)
  Widget _buildSection({required String title, required List<String> items}) {
    return Container(
      color: Colors.black,
      padding: const EdgeInsets.only(left: 20, right: 20, top: 15, bottom: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Divider(color: Colors.white70),
          ...items.map((item) => Padding(
            padding: const EdgeInsets.only(bottom: 5.0),
            child: Text(
              item,
              style: const TextStyle(color: Colors.white70, fontSize: 16),
            ),
          )).toList(),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CURRICULUM VITAE', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.blue.shade800,
        elevation: 0,
      ),

      body: SingleChildScrollView(
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
        // A. Profile Section
        Container(
        padding: const EdgeInsets.all(20.0),
        color: const Color(0xFF5A7E8A),
        child: Column(
          children: <Widget>[
            const CircleAvatar(
              radius: 50,
              // استبدل 'profile.jpg' بالاسم الفعلي لملف صورتك
              backgroundImage: AssetImage('assets/profile.jpg'),
            ),
            const SizedBox(height: 10),
            const Text('Ahmed Bajham', style: TextStyle(fontSize: 24, color: Colors.white, fontWeight: FontWeight.bold)),
            const SizedBox(height: 5),
            const Text('PROGRAMMING DEVELOPER', style: TextStyle(fontSize: 18, color: Colors.white70)),
          ],
        ),
      ),

      // B. Contact Information
      _buildContactRow(title: 'Email', value: 'abajaham55@gmail.com'),
      _buildContactRow(title: 'Phone', value: '+967 771 655 279'),

      // C. Skills Section
      _buildSection(
        title: 'SKILLS',
        items: ['1 - Flutter & Dart', '2 - REST APIs Integration', '3 - Git & Version Control'],
      ),

      // D. Academic Qualifications
      _buildSection(
        title: 'ACADEMIC QUALIFICATIONS',
        items: ['1 - Bachelor of Computer Science (2020)', '2 - Advanced Mobile Development Course'],
      ),
              // E. Practical Experience
              _buildSection(
                title: 'PROFESSIONAL EXPERIENCE',
                items: ['1 - Junior App Developer (2 years)', '2 - Development Team Lead (1 year)'],
              ),
            ],
        ),
      ),
    );
  }
}