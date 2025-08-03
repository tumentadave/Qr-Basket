
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:sizer/sizer.dart';
import 'package:vibration/vibration.dart';

import '../../core/app_export.dart';
import '../../theme/app_theme.dart';
import './widgets/bottom_overlay_widget.dart';
import './widgets/camera_overlay_widget.dart';
import './widgets/error_message_widget.dart';
import './widgets/loading_indicator_widget.dart';
import './widgets/scanning_reticle_widget.dart';

class QrScannerScreen extends StatefulWidget {
  const QrScannerScreen({super.key});

  @override
  State<QrScannerScreen> createState() => _QrScannerScreenState();
}

class _QrScannerScreenState extends State<QrScannerScreen>
    with WidgetsBindingObserver {
  QRViewController? _qrController;
  final GlobalKey _qrKey = GlobalKey(debugLabel: 'QR');

  bool _isFlashOn = false;
  bool _isScanning = true;
  bool _isLoading = false;
  bool _hasPermission = false;
  bool _showError = false;
  String _errorTitle = '';
  String _errorMessage = '';
  String _errorActionText = '';
  VoidCallback? _errorAction;
  String? _errorSecondaryActionText;
  VoidCallback? _errorSecondaryAction;

  // Mock recent scans data
  final List<Map<String, dynamic>> _recentScans = [
    {
      "id": 1,
      "title": "WiFi Network",
      "type": "wifi",
      "data": "WIFI:T:WPA;S:MyNetwork;P:password123;;",
      "timestamp": DateTime.now().subtract(const Duration(hours: 2)),
    },
    {
      "id": 2,
      "title": "Restaurant Menu",
      "type": "url",
      "data": "https://restaurant.com/menu",
      "timestamp": DateTime.now().subtract(const Duration(hours: 5)),
    },
    {
      "id": 3,
      "title": "Contact Card",
      "type": "contact",
      "data":
          "BEGIN:VCARD\nVERSION:3.0\nFN:John Doe\nORG:Company\nTEL:+1234567890\nEMAIL:john@example.com\nEND:VCARD",
      "timestamp": DateTime.now().subtract(const Duration(days: 1)),
    },
    {
      "id": 4,
      "title": "Event Ticket",
      "type": "text",
      "data": "EVENT-TICKET-ABC123-CONCERT-2025",
      "timestamp": DateTime.now().subtract(const Duration(days: 2)),
    },
    {
      "id": 5,
      "title": "Email Address",
      "type": "email",
      "data": "mailto:support@qrbasket.com?subject=Support Request",
      "timestamp": DateTime.now().subtract(const Duration(days: 3)),
    },
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _requestCameraPermission();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _qrController?.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_qrController == null) return;

    if (state == AppLifecycleState.inactive) {
      _qrController!.pauseCamera();
    } else if (state == AppLifecycleState.resumed) {
      _qrController!.resumeCamera();
    }
  }

  Future<void> _requestCameraPermission() async {
    if (kIsWeb) {
      setState(() {
        _hasPermission = true;
      });
      return;
    }

    final status = await Permission.camera.request();
    if (status.isGranted) {
      setState(() {
        _hasPermission = true;
      });
    } else if (status.isDenied) {
      _showPermissionError();
    } else if (status.isPermanentlyDenied) {
      _showPermissionDeniedError();
    }
  }

  void _showPermissionError() {
    setState(() {
      _showError = true;
      _errorTitle = 'Camera Permission Required';
      _errorMessage =
          'QR Basket needs camera access to scan QR codes. Please grant camera permission to continue.';
      _errorActionText = 'Grant Permission';
      _errorAction = _requestCameraPermission;
      _errorSecondaryActionText = 'Go Back';
      _errorSecondaryAction = () => Navigator.pop(context);
    });
  }

  void _showPermissionDeniedError() {
    setState(() {
      _showError = true;
      _errorTitle = 'Camera Access Denied';
      _errorMessage =
          'Camera permission has been permanently denied. Please enable it in your device settings to use the QR scanner.';
      _errorActionText = 'Open Settings';
      _errorAction = () async {
        await openAppSettings();
        Navigator.pop(context);
      };
      _errorSecondaryActionText = 'Go Back';
      _errorSecondaryAction = () => Navigator.pop(context);
    });
  }

  void _showScanError() {
    setState(() {
      _showError = true;
      _errorTitle = 'Scan Failed';
      _errorMessage =
          'Unable to read the QR code. Make sure the code is clear and well-lit, then try again.';
      _errorActionText = 'Try Again';
      _errorAction = () {
        setState(() {
          _showError = false;
          _isScanning = true;
        });
        _qrController?.resumeCamera();
      };
      _errorSecondaryActionText = 'Turn On Flash';
      _errorSecondaryAction = _toggleFlash;
    });
  }

  void _onQRViewCreated(QRViewController controller) {
    setState(() {
      _qrController = controller;
    });

    controller.scannedDataStream.listen((scanData) {
      if (_isScanning && scanData.code != null) {
        _handleScanResult(scanData.code!);
      }
    });
  }

  Future<void> _handleScanResult(String qrData) async {
    if (!_isScanning) return;

    setState(() {
      _isScanning = false;
      _isLoading = true;
    });

    // Pause camera
    await _qrController?.pauseCamera();

    // Trigger haptic feedback
    if (!kIsWeb) {
      try {
        if (await Vibration.hasVibrator() ?? false) {
          Vibration.vibrate(duration: 200);
        }
      } catch (e) {
        // Vibration not supported, continue silently
      }
    }

    // Simulate processing time
    await Future.delayed(const Duration(milliseconds: 800));

    setState(() {
      _isLoading = false;
    });

    // Navigate to save QR code screen with scanned data
    if (mounted) {
      final result = await Navigator.pushNamed(
        context,
        '/save-qr-code-screen',
        arguments: {
          'qrData': qrData,
          'scanTimestamp': DateTime.now(),
        },
      );

      // Resume scanning if user returns without saving
      if (result == null || result == false) {
        setState(() {
          _isScanning = true;
        });
        await _qrController?.resumeCamera();
      } else {
        // If QR was saved, go back to wallet home
        if (mounted) {
          Navigator.pop(context, true);
        }
      }
    }
  }

  Future<void> _toggleFlash() async {
    if (_qrController == null || kIsWeb) return;

    try {
      await _qrController!.toggleFlash();
      setState(() {
        _isFlashOn = !_isFlashOn;
      });

      // Hide error if it was showing
      if (_showError) {
        setState(() {
          _showError = false;
          _isScanning = true;
        });
        await _qrController?.resumeCamera();
      }
    } catch (e) {
      // Flash not supported on this device
    }
  }

  void _onRecentScanTap(Map<String, dynamic> scan) {
    Navigator.pushNamed(
      context,
      '/qr-code-detail-screen',
      arguments: scan,
    );
  }

  void _onClose() {
    Navigator.pop(context);
  }

  Widget _buildQRView() {
    if (!_hasPermission) {
      return Container(
        color: Colors.black,
        child: const Center(
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryCoral),
          ),
        ),
      );
    }

    return QRView(
      key: _qrKey,
      onQRViewCreated: _onQRViewCreated,
      overlay: QrScannerOverlayShape(
        borderColor: AppTheme.primaryCoral,
        borderRadius: 12,
        borderLength: 30,
        borderWidth: 4,
        cutOutSize: 60.w,
      ),
      onPermissionSet: (ctrl, p) {
        if (!p) {
          _showPermissionError();
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Camera view
          Positioned.fill(
            child: _buildQRView(),
          ),

          // Top overlay with close and flash buttons
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: CameraOverlayWidget(
              onClose: _onClose,
              onFlashToggle: _toggleFlash,
              isFlashOn: _isFlashOn,
              showFlash: !kIsWeb && _hasPermission,
            ),
          ),

          // Scanning reticle (only show when actively scanning)
          if (_isScanning && !_showError && !_isLoading)
            const Positioned.fill(
              child: ScanningReticleWidget(),
            ),

          // Bottom overlay with instructions and recent scans
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: BottomOverlayWidget(
              recentScans: _recentScans,
              onRecentScanTap: _onRecentScanTap,
            ),
          ),

          // Loading indicator
          if (_isLoading)
            const Positioned.fill(
              child: LoadingIndicatorWidget(
                message: 'Processing QR Code...',
              ),
            ),

          // Error overlay
          if (_showError)
            Positioned.fill(
              child: ErrorMessageWidget(
                title: _errorTitle,
                message: _errorMessage,
                actionText: _errorActionText,
                onAction: _errorAction ?? () {},
                secondaryActionText: _errorSecondaryActionText,
                onSecondaryAction: _errorSecondaryAction,
              ),
            ),
        ],
      ),
    );
  }
}
