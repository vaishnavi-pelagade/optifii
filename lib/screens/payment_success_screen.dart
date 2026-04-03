import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'order_details_screen.dart';

class PaymentSuccessScreen extends StatefulWidget {
  const PaymentSuccessScreen({super.key});

  @override
  State<PaymentSuccessScreen> createState() => _PaymentSuccessScreenState();
}

class _PaymentSuccessScreenState extends State<PaymentSuccessScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnim;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
    _scaleAnim = CurvedAnimation(parent: _controller, curve: Curves.elasticOut);
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  static const _bgGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF3B1F7A), Color(0xFF1A1040), Color(0xFF0D0B1E)],
    stops: [0.0, 0.45, 1.0],
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: _bgGradient),
        child: SafeArea(
          child: Column(
            children: [
              _buildTopBar(context),
              Expanded(
                child: Stack(
                  children: [
                    ..._buildFloatingDots(),
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ScaleTransition(
                            scale: _scaleAnim,
                            child: Container(
                              width: 100.w,
                              height: 100.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white, width: 3),
                                color: Colors.white.withValues(alpha: 0.05),
                              ),
                              child: Icon(Icons.check_rounded, color: Colors.white, size: 52.sp),
                            ),
                          ),
                          SizedBox(height: 32.h),
                          FadeTransition(
                            opacity: _fadeAnim,
                            child: Column(children: [
                              Text(
                                'Purchase Successful',
                                style: GoogleFonts.outfit(
                                    fontSize: 26.sp,
                                    fontWeight: FontWeight.w900,
                                    color: Colors.white,
                                    letterSpacing: -0.5),
                              ),
                              SizedBox(height: 10.h),
                              Text(
                                'Yahoo! You have successfully purchased an\nAmazon Voucher',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.outfit(
                                    fontSize: 14.sp,
                                    color: Colors.white.withValues(alpha: 0.60),
                                    height: 1.5),
                              ),
                            ]),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              _buildViewVoucherButton(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 36.w,
              height: 36.h,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 15.sp),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildFloatingDots() {
    final positions = [
      [0.12, 0.15], [0.85, 0.10], [0.05, 0.55],
      [0.90, 0.45], [0.20, 0.80], [0.75, 0.75],
      [0.50, 0.08], [0.40, 0.85],
    ];
    return positions.map((pos) => Positioned(
      left: MediaQuery.of(context).size.width * pos[0],
      top: MediaQuery.of(context).size.height * 0.55 * pos[1],
      child: Container(
        width: 7.w,
        height: 7.h,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withValues(alpha: 0.30),
        ),
      ),
    )).toList();
  }

  Widget _buildViewVoucherButton(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 36.h),
      child: GestureDetector(
        onTap: () => Navigator.push(
            context, MaterialPageRoute(builder: (_) => const OrderDetailsScreen())),
        child: Container(
          width: double.infinity,
          height: 54.h,
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30.r)),
          child: Center(
            child: Text('View Voucher',
                style: GoogleFonts.outfit(
                    fontSize: 16.sp, fontWeight: FontWeight.w700, color: const Color(0xFF1A1040))),
          ),
        ),
      ),
    );
  }
}
