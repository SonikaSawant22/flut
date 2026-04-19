import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const String title = 'Gesture Detector Demo';

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: title,
      home: LogoToggleScreen(),
    );
  }
}

class LogoToggleScreen extends StatefulWidget {
  const LogoToggleScreen({super.key});

  @override
  State<LogoToggleScreen> createState() => _LogoToggleScreenState();
}

class _LogoToggleScreenState extends State<LogoToggleScreen> {
  bool isITLogo = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("CHANGE STATE OF LOGO"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Image
            Padding(
              padding: const EdgeInsets.all(10),
              child: Image.network(
                isITLogo
                    ? "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQisgnrtL9P6y7mapAYEDeCSJag5lxZVIx6cw&s"
                    : "https://upload.wikimedia.org/wikipedia/commons/7/70/Apsit_crest.png",
                height: 200,
                width: 200,
              ),
            ),

            const SizedBox(height: 20),

            // Gesture Button
            GestureDetector(
              onTap: () {
                setState(() {
                  isITLogo = !isITLogo;
                });
              },
              child: Container(
                padding: const EdgeInsets.all(10),
                color: Colors.yellow.shade600,
                child: Text(
                  isITLogo
                      ? "THIS IS AN IT LOGO"
                      : "THIS IS AN APSIT LOGO",
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}