import 'package:flutter/material.dart';
import 'package:camera/camera.dart';

void main() async {
  // Ensure Flutter binding before using plugins (like camera)
  WidgetsFlutterBinding.ensureInitialized();

  final cameras = await availableCameras();
  runApp(CameraApp(initialCamera: cameras.first));
}

class CameraApp extends StatelessWidget {
  final CameraDescription initialCamera;
  const CameraApp({required this.initialCamera});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CameraScreen(camera: initialCamera),
    );
  }
}

class CameraScreen extends StatefulWidget {
  final CameraDescription camera;
  const CameraScreen({required this.camera});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  late CameraController controller;
  bool isReady = false;
  String status = 'Initializing camera...';
  String? imagePath;

  @override
  void initState() {
    super.initState();
    initCamera();
  }

  Future<void> initCamera() async {
    try {
      controller = CameraController(
        widget.camera,
        ResolutionPreset.medium,
      );

      await controller.initialize().then((_) {
        if (!mounted) return; // safety: don't update after dispose
        setState(() => isReady = true);
      });
    } catch (e) {
      debugPrint('Camera init error: $e');
      setState(() => status = 'Init failed: $e');
    }
  }

  Future<void> takePicture() async {
    if (!isReady || !controller.value.isInitialized) return;

    try {
      final image = await controller.takePicture();
      setState(() {
        imagePath = image.path;
        status = 'Captured: $imagePath';
      });
    } catch (e) {
      debugPrint('Capture error: $e');
      setState(() => status = 'Error: $e');
    }
  }

  @override
  void dispose() {
    controller.dispose(); // like defer cleanup in Go
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Camera Capture')),
      body: isReady
          ? CameraPreview(controller)
          : Center(child: Text(status)),
      floatingActionButton: isReady
          ? FloatingActionButton(
              onPressed: takePicture,
              child: const Icon(Icons.camera),
            )
          : null,
    );
  }
}
