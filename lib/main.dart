import 'package:flutter/material.dart';
import 'page1.dart';

void main() => runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: MyApp()));

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = MediaQuery.of(context).size.width < 500;
    return Scaffold(
      backgroundColor: isMobile ? Colors.white : Colors.blueGrey[50],
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: isMobile ? double.infinity : 400),
          child: Container(
            margin: isMobile ? EdgeInsets.zero : const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
            padding: const EdgeInsets.all(36),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(isMobile ? 0 : 50), boxShadow: isMobile ? null : const [BoxShadow(color: Colors.black12, blurRadius: 30, offset: Offset(0, 10))]),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Welcome to', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                const Text('PRAKTIKUM PAB 2026', style: TextStyle(fontSize: 16, color: Colors.grey, letterSpacing: 0.5)),
                const SizedBox(height: 20),
                const Text('1462300021', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                const Spacer(),
                Image.network('https://png.pngtree.com/png-clipart/20230915/original/pngtree-global-icon-for-web-design-logo-app-isolated-vector-vector-png-image_12189325.png', height: 220, errorBuilder: (c, e, s) => const Icon(Icons.public, size: 180, color: Colors.green)),
                const Spacer(),
                const Text('Muhammad RIzqi Sabaruddin', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800), textAlign: TextAlign.center),
                const SizedBox(height: 30),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF81C784), foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 55), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)), elevation: 0),
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Page1())),
                  child: const Text('Masuk', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
