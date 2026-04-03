import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class OrderDetailsLifestyleScreen extends StatefulWidget {
  const OrderDetailsLifestyleScreen({super.key});

  @override
  State<OrderDetailsLifestyleScreen> createState() => _OrderDetailsLifestyleScreenState();
}

class _OrderDetailsLifestyleScreenState extends State<OrderDetailsLifestyleScreen> {
  bool _showTerms = true;

  static const _bgGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF2D1A6B), Color(0xFF1A1040), Color(0xFF0D0B1E)],
    stops: [0.0, 0.4, 1.0],
  );

  static const _lipsum =
      'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla facilisi. '
      'Vivamus lacinia odio vitae vestibulum vestibulum. Cras venenatis euismod malesuada. '
      'Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium.';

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
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 8.h),
                      _buildBrandCard(),
                      SizedBox(height: 20.h),
                      _buildVoucherInfo(),
                      SizedBox(height: 20.h),
                      _buildReceiverSection(),
                      SizedBox(height: 20.h),
                      _buildCardDetailsSection(),
                      SizedBox(height: 20.h),
                      _buildTabSection(),
                      SizedBox(height: 40.h),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
      child: Row(children: [
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            width: 34.w,
            height: 34.h,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 14.sp),
          ),
        ),
        SizedBox(width: 16.w),
        Text('Order Details',
            style: GoogleFonts.outfit(fontSize: 18.sp, fontWeight: FontWeight.w700, color: Colors.white)),
      ]),
    );
  }

  Widget _buildBrandCard() {
    return Container(
      height: 140.h,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.15), blurRadius: 12)],
      ),
      child: Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text('lifestyle',
              style: GoogleFonts.outfit(
                  fontSize: 28.sp, fontWeight: FontWeight.w800, color: const Color(0xFF1A1040), letterSpacing: -1)),
          SizedBox(height: 4.h),
          Text('YOUR STYLE. YOUR STORE.',
              style: GoogleFonts.outfit(
                  fontSize: 9.sp, letterSpacing: 1.5, color: Colors.black38, fontWeight: FontWeight.w500)),
        ]),
      ),
    );
  }

  Widget _buildVoucherInfo() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Lifestyle Voucher',
              style: GoogleFonts.outfit(fontSize: 18.sp, fontWeight: FontWeight.w700, color: Colors.white)),
          SizedBox(height: 3.h),
          Text('Purchased on: 11/09/2025',
              style: GoogleFonts.outfit(fontSize: 12.sp, color: Colors.white.withValues(alpha: 0.45))),
        ]),
        Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Text('Rs. 2500',
              style: GoogleFonts.outfit(fontSize: 16.sp, fontWeight: FontWeight.w700, color: Colors.white)),
          SizedBox(height: 3.h),
          Text('Quantity: 1',
              style: GoogleFonts.outfit(fontSize: 12.sp, color: Colors.white.withValues(alpha: 0.45))),
        ]),
      ],
    );
  }

  Widget _buildReceiverSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Voucher Shared on',
            style: GoogleFonts.outfit(
                fontSize: 12.5.sp, color: Colors.white.withValues(alpha: 0.45), fontWeight: FontWeight.w500)),
        SizedBox(height: 12.h),
        Row(children: [
          _DetailColumn(label: 'Name', value: 'Tanish Shah'),
          SizedBox(width: 40.w),
          _DetailColumn(label: 'Phone', value: '+91 89985 89895'),
        ]),
        SizedBox(height: 12.h),
        _DetailColumn(label: 'Email ID', value: 'Sample@gmail.com'),
      ],
    );
  }

  Widget _buildCardDetailsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Card Details',
            style: GoogleFonts.outfit(
                fontSize: 12.5.sp, color: Colors.white.withValues(alpha: 0.45), fontWeight: FontWeight.w500)),
        SizedBox(height: 12.h),
        Row(children: [
          _DetailColumn(label: 'Card Number', value: 'XXXX XXXX XXXX XXXX'),
          SizedBox(width: 40.w),
          _DetailColumn(label: 'PIN', value: 'XXXXX'),
        ]),
      ],
    );
  }

  Widget _buildTabSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          _TabChip(
            label: 'Term & Conditions',
            isSelected: _showTerms,
            onTap: () => setState(() => _showTerms = true),
          ),
          SizedBox(width: 10.w),
          _TabChip(
            label: 'How to Redeem',
            isSelected: !_showTerms,
            onTap: () => setState(() => _showTerms = false),
          ),
        ]),
        SizedBox(height: 16.h),
        Text(_lipsum,
            style: GoogleFonts.outfit(fontSize: 12.5.sp, color: Colors.white.withValues(alpha: 0.50), height: 1.6)),
        SizedBox(height: 12.h),
        Text(_lipsum,
            style: GoogleFonts.outfit(fontSize: 12.5.sp, color: Colors.white.withValues(alpha: 0.50), height: 1.6)),
        SizedBox(height: 12.h),
        Text(_lipsum,
            style: GoogleFonts.outfit(fontSize: 12.5.sp, color: Colors.white.withValues(alpha: 0.50), height: 1.6)),
        SizedBox(height: 12.h),
        Text(_lipsum,
            style: GoogleFonts.outfit(fontSize: 12.5.sp, color: Colors.white.withValues(alpha: 0.50), height: 1.6)),
      ],
    );
  }
}

// ── Sub-widgets ────────────────────────────────────────────────────────────

class _DetailColumn extends StatelessWidget {
  final String label;
  final String value;
  const _DetailColumn({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: GoogleFonts.outfit(fontSize: 11.5.sp, color: Colors.white.withValues(alpha: 0.40))),
      SizedBox(height: 3.h),
      Text(value, style: GoogleFonts.outfit(fontSize: 13.5.sp, fontWeight: FontWeight.w600, color: Colors.white)),
    ]);
  }
}

class _TabChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  const _TabChip({required this.label, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white.withValues(alpha: 0.15) : Colors.transparent,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: Colors.white.withValues(alpha: isSelected ? 0.25 : 0.12)),
        ),
        child: Text(label,
            style: GoogleFonts.outfit(
                fontSize: 13.sp,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: Colors.white.withValues(alpha: isSelected ? 1.0 : 0.55))),
      ),
    );
  }
}
