import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mg_scanner/features/scanner/view_model/scanner_view_mode.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScannerScreen extends ConsumerStatefulWidget {
  const ScannerScreen({super.key});

  @override
  ConsumerState<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends ConsumerState<ScannerScreen>
    with WidgetsBindingObserver {
  late MobileScannerController controller;

  @override
  void initState() {
    super.initState();
    controller = MobileScannerController();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    controller.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// 🔥 Handle App Lifecycle (IMPORTANT)
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!controller.value.isInitialized) return;

    if (state == AppLifecycleState.paused) {
      controller.stop();
    } else if (state == AppLifecycleState.resumed) {
      controller.start();
    }
  }

  /// 🔍 Scan Handler
  void _onDetect(BarcodeCapture capture) {
    final scanState = ref.read(scannerViewModelProvider);

    if (scanState == ScanState.processing) return;

    final barcode = capture.barcodes.first;
    final code = barcode.rawValue;

    if (code == null || code.isEmpty) return;

    ref.read(scannerViewModelProvider.notifier).handleQR(code).then((_) {
      /// ✅ Success → close screen
      if (mounted) Navigator.pop(context);
    }).catchError((e) {
      /// ❌ Error → show message
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );

      /// 🔓 Reset for next scan
      ref.read(scannerViewModelProvider.notifier).reset();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(scannerViewModelProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Scan QR"),
      ),
      body: Stack(
        children: [
          /// 📷 Scanner
          MobileScanner(
            controller: controller,
            onDetect: _onDetect,
          ),

          /// 🎯 Overlay
          _buildOverlay(),

          /// ⏳ Loading
          if (state == ScanState.processing)
            Container(
              color: Colors.black.withValues(alpha:  0.6),
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            ),
        ],
      ),
    );
  }

  /// 🎯 Scanner UI
  Widget _buildOverlay() {
    return Center(
      child: Container(
        width: 260,
        height: 260,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.white, width: 3),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}