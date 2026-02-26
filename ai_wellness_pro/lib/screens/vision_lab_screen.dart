import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';

class VisionLabScreen extends StatefulWidget {
  const VisionLabScreen({super.key});

  @override
  State<VisionLabScreen> createState() => _VisionLabScreenState();
}

class _VisionLabScreenState extends State<VisionLabScreen> {
  CameraController? _controller;
  bool _isScanning = false;
  bool _showResult = false;
  Map<String, dynamic>? _analysisResults;

  Future<void> _initializeCamera() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) return;

      _controller = CameraController(
        cameras.firstWhere(
          (cam) => cam.lensDirection == CameraLensDirection.front,
          orElse: () => cameras.first,
        ),
        ResolutionPreset.medium,
      );

      await _controller!.initialize();
      if (mounted) setState(() {});
    } catch (e) {
      debugPrint("Camera initialization failed: $e");
    }
  }

  void _startScan() async {
    setState(() {
      _isScanning = true;
      _showResult = false;
    });

    await _initializeCamera();

    // Simulate AI analysis delay
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        setState(() {
          _isScanning = false;
          _showResult = true;
          _analysisResults = {
            "skin_score": 88,
            "hydration": "Optimal",
            "type": "Combination",
            "recommendation":
                "Increase Vitamin C intake and use a Niacinamide serum for cellular recovery.",
          };
          _controller?.dispose();
          _controller = null;
        });
      }
    });
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isScanning) return _buildScanningUI();
    if (_showResult) return _buildResultUI();

    return Center(
      child: FadeIn(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.camera_enhance,
              size: 100,
              color: Color(0xFF00d2ff),
            ),
            const SizedBox(height: 30),
            Text(
              'Deep Learning Vision Lab',
              style: GoogleFonts.outfit(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'AI-powered 3D skin & hair biometric scanner',
              style: TextStyle(color: Colors.white54, fontSize: 16),
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: _startScan,
              icon: const Icon(Icons.center_focus_strong),
              label: const Text('START BIO-SCAN'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFda1b60),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 25,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                textStyle: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Your camera will be used for biometric analysis",
              style: TextStyle(color: Colors.white24, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScanningUI() {
    return Stack(
      children: [
        if (_controller != null && _controller!.value.isInitialized)
          Positioned.fill(child: CameraPreview(_controller!))
        else
          Container(color: Colors.black),

        Container(
          color: Colors.black45,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SpinKitDoubleBounce(color: Color(0xFF00d2ff), size: 100),
                const SizedBox(height: 30),
                Text(
                  "AI BIOMETRIC SCAN IN PROGRESS...",
                  style: GoogleFonts.outfit(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Analyzing skin markers & hydration levels",
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 50),
                FadeInDown(
                  child: Container(
                    width: 300,
                    height: 2,
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF00d2ff),
                          blurRadius: 20,
                          spreadRadius: 5,
                        ),
                      ],
                      color: const Color(0xFF00d2ff),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildResultUI() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(40),
      child: FadeInUp(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.green, size: 40),
                const SizedBox(width: 15),
                Text(
                  "Scan Analysis Complete",
                  style: GoogleFonts.outfit(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),
            Row(
              children: [
                _buildScoreCard(
                  "Skin Health",
                  "${_analysisResults!['skin_score']}%",
                  Colors.orange,
                ),
                const SizedBox(width: 20),
                _buildScoreCard(
                  "Hydration",
                  _analysisResults!['hydration'],
                  Colors.blue,
                ),
                const SizedBox(width: 20),
                _buildScoreCard(
                  "Detected Type",
                  _analysisResults!['type'],
                  Colors.purple,
                ),
              ],
            ),
            const SizedBox(height: 40),
            Container(
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: const Color(0xFFda1b60).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFFda1b60).withValues(alpha: 0.3),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "🎯 AI Recommendation",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFda1b60),
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    _analysisResults!['recommendation'],
                    style: const TextStyle(fontSize: 18, height: 1.6),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            Center(
              child: TextButton(
                onPressed: () => setState(() => _showResult = false),
                child: const Text(
                  "NEW SCAN",
                  style: TextStyle(color: Colors.white54, letterSpacing: 2),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScoreCard(String title, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(25),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(20),
          border: Border(bottom: BorderSide(color: color, width: 4)),
        ),
        child: Column(
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Colors.white30,
                fontSize: 12,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 15),
            Text(
              value,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
