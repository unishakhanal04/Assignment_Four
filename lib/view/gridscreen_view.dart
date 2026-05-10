import 'package:flutter/material.dart';

class GridscreenView extends StatelessWidget {
  const GridscreenView({super.key});

  final List<Map<String, String>> items = const [
    {"name": "Laptop", "image": "assets/images/Laptop.png"},
    {"name": "Keyboard", "image": "assets/images/Keyboard.jpg"},
    {"name": "Mouse", "image": "assets/images/mouse.jpg"},
    {"name": "Printer", "image": "assets/images/printer.jpg"},
    {"name": "Headphone", "image": "assets/images/headphone.jpg"},
    {"name": "Mobile", "image": "assets/images/mobile.jpg"},
    {"name": "Camera", "image": "assets/images/camera.jpg"},
    {"name": "USB Drive", "image": "assets/images/pendrive.jpg"},
    {"name": "Monitor", "image": "assets/images/monitor.jpg"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Employee Items"), centerTitle: true),

      body: Padding(
        padding: const EdgeInsets.all(10),

        child: GridView.builder(
          itemCount: items.length,

          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.8,
          ),

          itemBuilder: (context, index) {
            return Card(
              elevation: 5,

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),

              child: Padding(
                padding: const EdgeInsets.all(8),

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    Image.asset(
                      items[index]['image']!,
                      height: 50,
                      width: 50,
                      fit: BoxFit.cover,
                    ),

                    const SizedBox(height: 10),

                    Text(
                      items[index]['name']!,
                      textAlign: TextAlign.center,

                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
