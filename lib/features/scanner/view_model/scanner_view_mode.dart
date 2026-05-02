import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:mg_scanner/core/services/launch_service.dart';
import 'package:mg_scanner/core/services/network_service.dart';
import 'package:mg_scanner/core/services/qr_service.dart';

final scannerViewModelProvider =
    StateNotifierProvider<ScannerViewModel, ScanState>((ref) {
  return ScannerViewModel(ref);
});

class ScannerViewModel extends StateNotifier<ScanState> {
  final Ref ref;

  ScannerViewModel(this.ref) : super(ScanState.idle);

  bool _isProcessing = false;

  Future<void> handleQR(String data) async {
    if (_isProcessing) return; // 🚫 Prevent duplicate

    _isProcessing = true;
    state = ScanState.processing;

    final parser = QRParserService();
    final launcher = LauncherService();
    final network = NetworkService();

    try {
      final type = parser.detectType(data);

      /// 🌐 Check internet only if needed
      if (_requiresInternet(type)) {
        final isConnected = await network.isConnected();
        if (!isConnected) {
          throw Exception("Internet connection required");
        }
      }

      /// 🚀 Launch
      await launcher.launch(data);

      state = ScanState.success;
    } catch (e) {
      state = ScanState.error;
      rethrow;
    } finally {
      _isProcessing = false;
    }
  }

  bool _requiresInternet(QRType type) {
    return type == QRType.url ||
        type == QRType.instagram ||
        type == QRType.whatsapp;
  }

  void reset() {
    state = ScanState.idle;
  }
}

enum ScanState {
  idle,
  scanning,
  processing,
  success,
  error
}