import 'package:flutter/material.dart';
import 'screen/item.dart'; // import หน้า Item

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mobile Lab 4 - Food Menu',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'เมนูอาหาร'),
      debugShowCheckedModeBanner: false, // ซ่อน debug banner
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _selectedIndex = 0;
  
  // รายการหน้าที่จะแสดงใน Bottom Navigation
  final List<Widget> _pages = [
    const Item(), // หน้าเมนูอาหาร
    const Center(
      child: Text(
        'หน้าโปรด',
        style: TextStyle(fontSize: 24),
      ),
    ),
    const Center(
      child: Text(
        'ตระกร้า',
        style: TextStyle(fontSize: 24),
      ),
    ),
    const Center(
      child: Text(
        'โปรไฟล์',
        style: TextStyle(fontSize: 24),
      ),
    ),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 233, 232, 232),
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 214, 186, 250),
        elevation: 0,
      ),
      body: _pages[_selectedIndex], // แสดงหน้าตาม index ที่เลือก
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: const Color.fromARGB(255, 182, 217, 248),
        unselectedItemColor: const Color.fromARGB(255, 240, 179, 225),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant_menu),
            label: 'เมนู',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'โปรด',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'ตระกร้า',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'โปรไฟล์',
          ),
        ],
      ),
    );
  }
}