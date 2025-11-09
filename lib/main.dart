import 'package:flutter/material.dart';

void main() {
  runApp(const LatihanBabTigaApp());
}

class LatihanBabTigaApp extends StatelessWidget {
  const LatihanBabTigaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Latihan Bab 3.4',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
      ),
      home: DefaultTabController(
        length: 2, 
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Latihan Bab 3.4: Layout'),
            bottom: const TabBar(
              tabs: [
                Tab(text: 'Dasar (1 & 2)'),
                Tab(text: 'Responsif (3 & 4)'),
              ],
            ),
          ),
          body: const TabBarView(
            children: [
              LatihanDasarPage(),
              LatihanResponsifPage(),
            ],
          ),
        ),
      ),
    );
  }
}

// ==========================================================
// TAB 1: Latihan Dasar (Column, Row, Stack)
// ==========================================================

class LatihanDasarPage extends StatelessWidget {
  const LatihanDasarPage({super.key});

  // Latihan 1: Column dan Row
  Widget _buildLatihanSatu() {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(border: Border.all(color: Colors.blueGrey)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween, 
        crossAxisAlignment: CrossAxisAlignment.stretch, 
        children: <Widget>[
          const Text('1. Teks Judul', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold)),
          
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.image, size: 50, color: Colors.indigo),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('Gambar Detail A'),
                  Text('Gambar Detail B'),
                ],
              ),
            ],
          ),
          
          const SizedBox(height: 10),
          const Text('Layout Dasar dengan kombinasi Column & Row.', textAlign: TextAlign.center),
        ],
      ),
    );
  }

  // Latihan 2: Stack dan Positioned
  Widget _buildLatihanDua() {
    return Container(
      margin: const EdgeInsets.only(top: 20),
      width: 250,
      height: 250,
      decoration: BoxDecoration(border: Border.all(color: Colors.red)),
      child: Stack(
        children: <Widget>[
          Container(
            color: Colors.pink[100],
            child: const Center(child: Text('Lapisan Dasar')),
          ),
          
          Positioned(
            top: 10,
            left: 10,
            child: ElevatedButton(onPressed: () {}, child: const Text('Top-Left')),
          ),

          const Positioned(
            bottom: 20,
            right: 20,
            child: Icon(Icons.favorite, size: 40, color: Colors.red),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            const Text('Latihan 1: Column & Row', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            _buildLatihanSatu(),
            
            const Divider(height: 40, thickness: 2),
            
            const Text('Latihan 2: Stack & Positioned', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            _buildLatihanDua(),
          ],
        ),
      ),
    );
  }
}

// ==========================================================
// TAB 2: Latihan Responsif (Expanded, Flexible, Kombinasi)
// ==========================================================

class LatihanResponsifPage extends StatelessWidget {
  const LatihanResponsifPage({super.key});

  Widget _buildLatihanTigaEmpat() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        // Expanded (Mengisi Sisa Ruang)
        const Padding(
          padding: EdgeInsets.only(bottom: 8.0, top: 15.0),
          child: Text('Latihan 3A: Expanded', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        SizedBox(
          height: 50,
          child: Row(
            children: <Widget>[
              Expanded(
                child: Container(
                  color: Colors.purple[400],
                  child: const Center(child: Text('Expanded', style: TextStyle(color: Colors.white))),
                ),
              ),
              Container(
                width: 80,
                color: Colors.purple[200],
                child: const Center(child: Text('Fixed 80')),
              ),
            ],
          ),
        ),
        
        // Flexible (Rasio 2:1)
        const Padding(
          padding: EdgeInsets.only(bottom: 8.0, top: 25.0),
          child: Text('Latihan 3B: Flexible (Rasio 2:1)', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        SizedBox(
          height: 50,
          child: Row(
            children: <Widget>[
              Flexible(
                flex: 2,
                child: Container(
                  color: Colors.teal[400],
                  child: const Center(child: Text('Flex 2', style: TextStyle(color: Colors.white))),
                ),
              ),
              Flexible(
                flex: 1,
                child: Container(
                  color: Colors.teal[200],
                  child: const Center(child: Text('Flex 1')),
                ),
              ),
            ],
          ),
        ),
        
        // Kombinasi Responsif (Latihan 4)
        const Padding(
          padding: EdgeInsets.only(bottom: 8.0, top: 25.0),
          child: Text('Latihan 4: Kombinasi Responsif (ListView)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),
        
        Expanded( 
          child: ListView(
            children: [
              _buildResponsiveListItem('Item Baris 1', Icons.person, Colors.brown),
              _buildResponsiveListItem('Item Baris 2', Icons.settings, Colors.blue),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildResponsiveListItem(String title, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 15.0),
            child: Icon(icon, color: color, size: 30),
          ),
          Expanded(
            child: Text(title, style: const TextStyle(fontSize: 16)),
          ),
          const Text('Detail >', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: _buildLatihanTigaEmpat(),
    );
  }
}