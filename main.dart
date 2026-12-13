import 'package:flutter/material.dart';

void main() {
  runApp(const DevOpsLabApp());
}

class DevOpsLabApp extends StatelessWidget {
  const DevOpsLabApp({super.key});

  static const String buildLabel = String.fromEnvironment(
    'BUILD_LABEL',
    defaultValue: 'Built Locally',
  );
  static const String buildNumber = String.fromEnvironment(
    'BUILD_NUMBER',
    defaultValue: 'Local',
  );
  static const String buildTool = String.fromEnvironment(
    'BUILD_TOOL',
    defaultValue: 'Manual Run',
  );

  @override
  Widget build(BuildContext context) {
    final bool isDevOps = buildTool != 'Manual Run';

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('DevOps Lab Test'),
          backgroundColor: isDevOps ? Colors.green : Colors.blueGrey,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: Card(
            elevation: 4,
            margin: const EdgeInsets.all(24),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    isDevOps ? Icons.verified : Icons.laptop,
                    size: 64,
                    color: isDevOps ? Colors.green : Colors.blueGrey,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    buildLabel,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text('Tool: $buildTool', style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 4),
                  Text('Build #: $buildNumber', style: const TextStyle(fontSize: 16)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
