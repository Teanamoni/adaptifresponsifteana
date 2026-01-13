import 'package:flutter/material.dart';

// Import file praktikum tetap sama
import 'praktikum2_1_mediaquery.dart';
import 'praktikum2_2_responsive_row_column.dart';
import 'praktikum2_3_layoutbuilder.dart';
import 'praktikum2_4_grid_adaptive.dart';
import 'praktikum2_5_mini_project_responsive.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Praktikum Desain Adaptif & Responsif',
      theme: ThemeData(
        useMaterial3: true,
        // Menggunakan font yang lebih soft jika ada, atau default san-serif
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFFB7B7), // Pink Pastel
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFFDF7F7), // Background krem sangat muda
      ),
      home: const MainMenu(),
    );
  }
}

class MainMenu extends StatelessWidget {
  const MainMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '✨ My Learning Journey ✨', 
          style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1.2),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFFFE4E1), Color(0xFFFFB7B7)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          // Background dekoratif lembut
          image: DecorationImage(
            image: NetworkImage('https://www.transparenttextures.com/patterns/cubes.png'),
            opacity: 0.05,
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          children: [
            const Text(
              "Pilih Modul Praktikum 🎨",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF8D6E63),
              ),
            ),
            const SizedBox(height: 20),
            _buildMenuCard(
              context,
              '2.1 - MediaQuery',
              'Cek ukuran layar kamu!',
              Icons.auto_awesome,
              const Color(0xFFAEC6CF), // Pastel Blue
              const Praktikum21Mediaquery(),
            ),
            _buildMenuCard(
              context,
              '2.2 - Responsif Dasar',
              'Row & Column Magic',
              Icons.extension_rounded,
              const Color(0xFFBDB2FF), // Pastel Purple
              const Praktikum22ResponsiveRowColumn(),
            ),
            _buildMenuCard(
              context,
              '2.3 - LayoutBuilder',
              'Widget yang pintar!',
              Icons.auto_fix_high,
              const Color(0xFFFFD1DC), // Pastel Pink
              const Praktikum23LayoutBuilder(),
            ),
            _buildMenuCard(
              context,
              '2.4 - Grid Adaptif',
              'Susunan kotak cantik',
              Icons.grid_view_rounded,
              const Color(0xFFCAFFBF), // Pastel Green
              const Praktikum24GridAdaptive(),
            ),
            _buildMenuCard(
              context,
              '2.5 - Mini Project',
              'Karya terbaik kita!',
              Icons.stars_rounded,
              const Color(0xFFFFE5B4), // Pastel Peach
              const Praktikum25MiniProject(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    Color color,
    Widget page,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color.withOpacity(0.9), size: 30),
          ),
          title: Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Color(0xFF5D4037),
            ),
          ),
          subtitle: Text(
            subtitle,
            style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
          ),
          trailing: Icon(Icons.chevron_right_rounded, color: Colors.grey.shade400),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => page),
            );
          },
        ),
      ),
    );
  }
}