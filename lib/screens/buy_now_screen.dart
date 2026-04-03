import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'payment_success_screen.dart';

class BuyNowScreen extends StatelessWidget {
  const BuyNowScreen({super.key});

  static const _bgGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF2D1A6B), Color(0xFF1A1040), Color(0xFF0D0B1E)],
    stops: [0.0, 0.4, 1.0],
  );

  static const _lipsumShort =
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
                      _buildOrderSummaryCard(),
                      SizedBox(height: 16.h),
                      _buildProceedButton(context),
                      SizedBox(height: 20.h),
                      _buildVoucherPreviewCard(),
                      SizedBox(height: 24.h),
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
          SizedBox(width: 16.w),
          Text('Rewards',
              style: GoogleFonts.outfit(fontSize: 18.sp, fontWeight: FontWeight.w700, color: Colors.white)),
        ],
      ),
    );
  }

  Widget _buildOrderSummaryCard() {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Order Summary',
              style: GoogleFonts.outfit(fontSize: 17.sp, fontWeight: FontWeight.w700, color: Colors.white)),
          SizedBox(height: 16.h),
          _buildSummaryRow('Flipkart voucher', '₹ 1,000', isHeader: true),
          SizedBox(height: 12.h),
          _buildDivider(),
          SizedBox(height: 12.h),
          _buildSummaryRow('Net order Value', '₹ 1,000'),
          SizedBox(height: 8.h),
          _buildSummaryRow('Total Discount value', '-₹50', isDiscount: true),
          SizedBox(height: 8.h),
          _buildSummaryRow('Total Order Value (Inc. all Taxes)', '₹ 950'),
          SizedBox(height: 16.h),
          _buildDivider(),
          SizedBox(height: 14.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('You Pay',
                  style: GoogleFonts.outfit(fontSize: 16.sp, fontWeight: FontWeight.w700, color: Colors.white)),
              Row(children: [
                Text('Rs. 1000  ',
                    style: GoogleFonts.outfit(
                        fontSize: 13.sp,
                        color: Colors.white.withValues(alpha: 0.40),
                        decoration: TextDecoration.lineThrough,
                        decorationColor: Colors.white.withValues(alpha: 0.40))),
                Text('Rs. 950',
                    style: GoogleFonts.outfit(fontSize: 20.sp, fontWeight: FontWeight.w800, color: Colors.white)),
              ]),
            ],
          ),
          SizedBox(height: 14.h),
          _buildDivider(),
          SizedBox(height: 12.h),
          Row(children: [
            Icon(Icons.bolt, color: const Color(0xFFFFD700), size: 16.sp),
            SizedBox(width: 4.w),
            RichText(
              text: TextSpan(
                style: GoogleFonts.outfit(fontSize: 12.5.sp, color: Colors.white.withValues(alpha: 0.6)),
                children: [
                  const TextSpan(text: 'Woah! You just received a total '),
                  TextSpan(
                      text: 'discount of ₹50',
                      style: GoogleFonts.outfit(
                          fontSize: 12.5.sp, color: const Color(0xFF7B5CF5), fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          ]),
          SizedBox(height: 10.h),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(Icons.lock_outline, size: 13.sp, color: Colors.white.withValues(alpha: 0.40)),
            SizedBox(width: 4.w),
            Text('Safe & secure payment',
                style: GoogleFonts.outfit(fontSize: 11.5.sp, color: Colors.white.withValues(alpha: 0.40))),
            SizedBox(width: 6.w),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(6.r),
              ),
              child: Text('razorpay',
                  style: GoogleFonts.outfit(
                      fontSize: 11.sp, fontWeight: FontWeight.w700, color: Colors.white.withValues(alpha: 0.70))),
            ),
          ]),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isHeader = false, bool isDiscount = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(label,
              style: GoogleFonts.outfit(
                  fontSize: isHeader ? 14.sp : 13.sp,
                  fontWeight: isHeader ? FontWeight.w600 : FontWeight.w400,
                  color: Colors.white.withValues(alpha: isHeader ? 0.9 : 0.6))),
        ),
        Text(value,
            style: GoogleFonts.outfit(
                fontSize: isHeader ? 14.sp : 13.sp,
                fontWeight: isHeader ? FontWeight.w600 : FontWeight.w500,
                color: isDiscount ? const Color(0xFF5FC88F) : Colors.white.withValues(alpha: 0.85))),
      ],
    );
  }

  Widget _buildDivider() => Divider(color: Colors.white.withValues(alpha: 0.10), height: 1);

  Widget _buildProceedButton(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const PaymentSuccessScreen()),
        (route) => route.isFirst,
      ),
      child: Container(
        width: double.infinity,
        height: 54.h,
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30.r)),
        child: Center(
          child: Text('Proceed to Pay',
              style: GoogleFonts.outfit(
                  fontSize: 16.sp, fontWeight: FontWeight.w700, color: const Color(0xFF1A1040))),
        ),
      ),
    );
  }

  Widget _buildVoucherPreviewCard() {
    return Container(
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1640),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Row(
        children: [
          Container(
            width: 62.w,
            height: 62.h,
            decoration: BoxDecoration(color: const Color(0xFF3B63E8), borderRadius: BorderRadius.circular(12.r)),
            child: Center(
              child: Text('f',
                  style: TextStyle(
                      color: const Color(0xFFFFCC00),
                      fontSize: 34.sp,
                      fontWeight: FontWeight.bold,
                      fontStyle: FontStyle.italic)),
            ),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Flipkart Voucher',
                  style: GoogleFonts.outfit(fontSize: 15.sp, fontWeight: FontWeight.w700, color: Colors.white)),
              SizedBox(height: 2.h),
              Text('Quantity: 1',
                  style: GoogleFonts.outfit(fontSize: 12.sp, color: Colors.white.withValues(alpha: 0.5))),
            ]),
          ),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text('Rs. 1000',
                style: GoogleFonts.outfit(
                    fontSize: 12.sp,
                    color: Colors.white.withValues(alpha: 0.40),
                    decoration: TextDecoration.lineThrough,
                    decorationColor: Colors.white.withValues(alpha: 0.40))),
            Text('Rs. 950',
                style: GoogleFonts.outfit(fontSize: 16.sp, fontWeight: FontWeight.w700, color: Colors.white)),
          ]),
        ],
      ),
    );
  }

  Widget _buildTabSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          _TabChip(label: 'Term & Conditions', isSelected: true),
          SizedBox(width: 10.w),
          _TabChip(label: 'How to Redeem', isSelected: false),
        ]),
        SizedBox(height: 16.h),
        Text(_lipsumShort,
            style: GoogleFonts.outfit(fontSize: 12.5.sp, color: Colors.white.withValues(alpha: 0.50), height: 1.6)),
        SizedBox(height: 12.h),
        Text(_lipsumShort,
            style: GoogleFonts.outfit(fontSize: 12.5.sp, color: Colors.white.withValues(alpha: 0.50), height: 1.6)),
        SizedBox(height: 12.h),
        Text(_lipsumShort,
            style: GoogleFonts.outfit(fontSize: 12.5.sp, color: Colors.white.withValues(alpha: 0.50), height: 1.6)),
      ],
    );
  }
}

class _TabChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  const _TabChip({required this.label, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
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
    );
  }
}
