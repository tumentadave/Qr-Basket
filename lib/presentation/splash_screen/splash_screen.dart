import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../theme/app_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoAnimationController;
  late AnimationController _backgroundAnimationController;
  late Animation<double> _logoScaleAnimation;
  late Animation<double> _logoFadeAnimation;
  late Animation<double> _backgroundAnimation;

  bool _isInitializing = true;
  String _initializationStatus = 'Initializing QR Basket...';

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _initializeApp();
  }

  void _setupAnimations() {
    // Logo animation controller
    _logoAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    // Background gradient animation controller
    _backgroundAnimationController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    // Logo scale animation with bounce effect
    _logoScaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoAnimationController,
      curve: Curves.elasticOut,
    ));

    // Logo fade animation
    _logoFadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoAnimationController,
      curve: const Interval(0.0, 0.6, curve: Curves.easeIn),
    ));

    // Background gradient animation
    _backgroundAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _backgroundAnimationController,
      curve: Curves.easeInOut,
    ));

    // Start animations
    _backgroundAnimationController.forward();
    Future.delayed(const Duration(milliseconds: 300), () {
      _logoAnimationController.forward();
    });
  }

  Future<void> _initializeApp() async {
    try {
      // Set status bar color to match coral theme
      SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(
          statusBarColor: AppTheme.primaryCoral,
          statusBarIconBrightness: Brightness.light,
          systemNavigationBarColor: AppTheme.primaryCoral,
          systemNavigationBarIconBrightness: Brightness.light,
        ),
      );

      // Initialize app components with realistic timing
      await _performInitializationSteps();

      // Navigate to appropriate screen after initialization
      await _navigateToNextScreen();
    } catch (e) {
      _handleInitializationError(e);
    }
  }

  Future<void> _performInitializationSteps() async {
    // Step 1: Initialize local storage
    setState(() {
      _initializationStatus = 'Setting up local storage...';
    });
    await Future.delayed(const Duration(milliseconds: 600));

    // Step 2: Request camera permissions
    setState(() {
      _initializationStatus = 'Requesting camera permissions...';
    });
    await Future.delayed(const Duration(milliseconds: 500));

    // Step 3: Load saved QR codes
    setState(() {
      _initializationStatus = 'Loading saved QR codes...';
    });
    await Future.delayed(const Duration(milliseconds: 400));

    // Step 4: Initialize QR scanner
    setState(() {
      _initializationStatus = 'Preparing QR scanner...';
    });
    await Future.delayed(const Duration(milliseconds: 500));

    // Step 5: Final setup
    setState(() {
      _initializationStatus = 'Almost ready...';
      _isInitializing = false;
    });
    await Future.delayed(const Duration(milliseconds: 300));
  }

  Future<void> _navigateToNextScreen() async {
    // Wait for animations to complete
    await Future.delayed(const Duration(milliseconds: 500));

    if (mounted) {
      // Navigate to QR wallet home screen
      Navigator.pushReplacementNamed(context, '/qr-wallet-home-screen');
    }
  }

  void _handleInitializationError(dynamic error) {
    setState(() {
      _initializationStatus = 'Initialization failed. Retrying...';
    });

    // Retry initialization after a delay
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        _initializeApp();
      }
    });
  }

  @override
  void dispose() {
    _logoAnimationController.dispose();
    _backgroundAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: _backgroundAnimation,
        builder: (context, child) {
          return Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppTheme.primaryCoral,
                  Color.lerp(
                    AppTheme.primaryCoral,
                    AppTheme.primaryTeal,
                    _backgroundAnimation.value * 0.3,
                  )!,
                  AppTheme.primaryTeal,
                ],
                stops: [
                  0.0,
                  0.5 + (_backgroundAnimation.value * 0.2),
                  1.0,
                ],
              ),
            ),
            child: SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Spacer to push content to center
                  const Spacer(flex: 2),

                  // Animated Logo Section
                  AnimatedBuilder(
                    animation: _logoAnimationController,
                    builder: (context, child) {
                      return Transform.scale(
                        scale: _logoScaleAnimation.value,
                        child: FadeTransition(
                          opacity: _logoFadeAnimation,
                          child: _buildLogoSection(),
                        ),
                      );
                    },
                  ),

                  SizedBox(height: 8.h),

                  // App Name
                  AnimatedBuilder(
                    animation: _logoFadeAnimation,
                    builder: (context, child) {
                      return FadeTransition(
                        opacity: _logoFadeAnimation,
                        child: Text(
                          'QR Basket',
                          style: AppTheme.lightTheme.textTheme.displayMedium
                              ?.copyWith(
                            color: AppTheme.pureWhite,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.2,
                            shadows: [
                              Shadow(
                                offset: const Offset(0, 2),
                                blurRadius: 4,
                                color:
                                    AppTheme.neutralDark.withValues(alpha: 0.3),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),

                  SizedBox(height: 2.h),

                  // Tagline
                  AnimatedBuilder(
                    animation: _logoFadeAnimation,
                    builder: (context, child) {
                      return FadeTransition(
                        opacity: _logoFadeAnimation,
                        child: Text(
                          'Your Digital QR Code Wallet',
                          style: AppTheme.lightTheme.textTheme.titleMedium
                              ?.copyWith(
                            color: AppTheme.pureWhite.withValues(alpha: 0.9),
                            fontWeight: FontWeight.w400,
                            letterSpacing: 0.5,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      );
                    },
                  ),

                  const Spacer(flex: 2),

                  // Loading Section
                  _buildLoadingSection(),

                  SizedBox(height: 6.h),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildLogoSection() {
    return Container(
      width: 32.w,
      height: 32.w,
      decoration: BoxDecoration(
        color: AppTheme.pureWhite,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppTheme.neutralDark.withValues(alpha: 0.2),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Basket base
          Container(
            width: 24.w,
            height: 16.w,
            decoration: BoxDecoration(
              color: AppTheme.secondaryCoral,
              borderRadius: BorderRadius.circular(12),
            ),
          ),

          // Basket weave pattern
          Positioned(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildWeaveRow(true),
                SizedBox(height: 1.w),
                _buildWeaveRow(false),
                SizedBox(height: 1.w),
                _buildWeaveRow(true),
                SizedBox(height: 1.w),
                _buildWeaveRow(false),
              ],
            ),
          ),

          // QR code pattern overlay
          Positioned(
            top: 8.w,
            child: Container(
              width: 8.w,
              height: 8.w,
              decoration: BoxDecoration(
                color: AppTheme.neutralDark,
                borderRadius: BorderRadius.circular(2),
              ),
              child: GridView.builder(
                padding: EdgeInsets.all(0.5.w),
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 1,
                  crossAxisSpacing: 1,
                ),
                itemCount: 9,
                itemBuilder: (context, index) {
                  final isVisible = [0, 2, 3, 5, 6, 8].contains(index);
                  return Container(
                    decoration: BoxDecoration(
                      color:
                          isVisible ? AppTheme.pureWhite : Colors.transparent,
                      borderRadius: BorderRadius.circular(0.5),
                    ),
                  );
                },
              ),
            ),
          ),

          // Basket handle
          Positioned(
            top: 4.w,
            child: Container(
              width: 16.w,
              height: 3.w,
              decoration: BoxDecoration(
                color: Colors.transparent,
                border: Border.all(
                  color: AppTheme.primaryCoral,
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeaveRow(bool offsetPattern) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(6, (index) {
        final isVisible = offsetPattern ? index % 2 == 0 : index % 2 == 1;

        return Container(
          width: 3.w,
          height: 1.5.w,
          margin: EdgeInsets.symmetric(horizontal: 0.2.w),
          decoration: BoxDecoration(
            color: isVisible
                ? AppTheme.primaryCoral.withValues(alpha: 0.7)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(1),
          ),
        );
      }),
    );
  }

  Widget _buildLoadingSection() {
    return Column(
      children: [
        // Loading indicator
        SizedBox(
          width: 6.w,
          height: 6.w,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation<Color>(
              AppTheme.pureWhite.withValues(alpha: 0.8),
            ),
          ),
        ),

        SizedBox(height: 3.h),

        // Loading status text
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: Text(
            _initializationStatus,
            key: ValueKey(_initializationStatus),
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.pureWhite.withValues(alpha: 0.8),
              fontWeight: FontWeight.w400,
            ),
            textAlign: TextAlign.center,
          ),
        ),

        SizedBox(height: 1.h),

        // Progress dots
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(3, (index) {
            return AnimatedContainer(
              duration: Duration(milliseconds: 300 + (index * 100)),
              margin: EdgeInsets.symmetric(horizontal: 1.w),
              width: _isInitializing ? 2.w : 1.w,
              height: _isInitializing ? 2.w : 1.w,
              decoration: BoxDecoration(
                color: AppTheme.pureWhite.withValues(
                  alpha: _isInitializing ? 0.8 : 0.4,
                ),
                shape: BoxShape.circle,
              ),
            );
          }),
        ),
      ],
    );
  }
}
