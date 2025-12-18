import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: const AppBar(title: Text('Asset Test')),
        body: Center(
          child: Column(
            children: [
              const Text('Testing Assets:', style: TextStyle(fontSize: 20)),
              const SizedBox(height: 20),
              // Test edit icon
              Image.asset('assets/icon/edit1.png', width: 50, height: 50),
              const SizedBox(height: 20),
              // Test delete icon
              Image.asset('assets/icon/hapus.png', width: 50, height: 50),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  // Check asset manifest
                  DefaultAssetBundle.of(
                    context,
                  ).loadString('AssetManifest.json').then((manifest) {
                    if (manifest != null) {
                      final manifestMap = Map<String, dynamic>.from(manifest);
                      debugPrint(
                        'Edit icon in manifest: ${manifestMap.containsKey('assets/icon/edit1.png')}',
                      );
                      debugPrint(
                        'Delete icon in manifest: ${manifestMap.containsKey('assets/icon/hapus.png')}',
                      );
                    }
                  });
                },
                child: const Text('Check Assets'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
