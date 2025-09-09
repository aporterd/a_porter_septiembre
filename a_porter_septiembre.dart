import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const purple = Color(0xFF7C4DFF);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: purple,
          elevation: 0,
          leading: Container(
            margin: const EdgeInsets.all(12),
            width: 24,
            height: 24,
            color: Colors.white,
          ),
          title: Container(
            height: 20,
            width: 180,
            color: Colors.white,
          ),
          actions: [
            Container(
              margin: const EdgeInsets.only(right: 16),
              width: 24,
              height: 24,
              color: Colors.white,
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              height: 56,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.grey.shade400,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'post para facebook (horizontal)',
                style: TextStyle(color: Colors.black87, fontSize: 16),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Container(
                  width: 64,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade700,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    height: 44,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    height: 44,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    height: 44,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _tile(purple)),
                const SizedBox(width: 16),
                Expanded(child: _tile(purple)),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _tile(purple)),
                const SizedBox(width: 16),
                Expanded(child: _tile(purple)),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _tile(purple)),
                const SizedBox(width: 16),
                Expanded(child: _tile(purple)),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _tile(purple)),
                const SizedBox(width: 16),
                Expanded(child: _tile(purple)),
              ],
            ),
          ],
        ),
        bottomNavigationBar: Container(
          height: 64,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: Colors.grey.shade300)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(),
              _navItem(),
              _navItem(),
              _navItem(),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _tile(Color purple) {
  return Stack(
    children: [
      Container(
        height: 160, // cuadrado en móvil
        decoration: BoxDecoration(
          color: Colors.grey.shade400,
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      Positioned(
        top: 12,
        right: 56,
        child: Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: purple,
            borderRadius: BorderRadius.circular(6),
          ),
        ),
      ),
      Positioned(
        top: 12,
        right: 16,
        child: Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: purple,
            borderRadius: BorderRadius.circular(6),
          ),
        ),
      ),
    ],
  );
}

Widget _navItem() {
  return Container(
    width: 44,
    height: 44,
    decoration: BoxDecoration(
      color: Colors.grey.shade700,
      borderRadius: BorderRadius.circular(8),
    ),
  );
}
