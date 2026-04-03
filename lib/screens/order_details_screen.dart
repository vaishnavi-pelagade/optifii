import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class OrderDetailsScreen extends StatefulWidget {
  const OrderDetailsScreen({super.key});

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
  bool _showTerms = true;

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
                      _buildBrandCard(),
                      SizedBox(height: 20.h),
                      _buildVoucherInfo(),
                      SizedBox(height: 20.h),
                      _buildReceiverDetails(),
                      SizedBox(height: 20.h),
                      _buildVoucherDetails(),
                      SizedBox(height: 20.h),
                      _buildOrderSummaryCard(),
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
          Text('Order Details',
              style: GoogleFonts.outfit(fontSize: 18.sp, fontWeight: FontWeight.w700, color: Colors.white)),
        ],
      ),
    );
  }

  Widget _buildBrandCard() {
    return Container(
      height: 130.h,
      decoration: BoxDecoration(color: const Color(0xFF3B63E8), borderRadius: BorderRadius.circular(16.r)),
      child: Center(
        child: Container(
          width: 72.w,
          height: 72.h,
          decoration: BoxDecoration(
            color: const Color(0xFFFFCC00),
            borderRadius: BorderRadius.circular(14.r),
            boxShadow: [BoxShadow(color: const Color(0xFFFFCC00).withValues(alpha: 0.3), blurRadius: 20)],
          ),
          child: Center(
            child: Text('f',
                style: TextStyle(
                    color: const Color(0xFF2874F0),
                    fontSize: 40.sp,
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic)),
          ),
        ),
      ),
    );
  }

  Widget _buildVoucherInfo() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Flipkart Voucher',
              style: GoogleFonts.outfit(fontSize: 18.sp, fontWeight: FontWeight.w700, color: Colors.white)),
          SizedBox(height: 3.h),
          Text('Purchased on: 31/10/2025',
              style: GoogleFonts.outfit(fontSize: 12.sp, color: Colors.white.withValues(alpha: 0.45))),
        ]),
        Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Text('Rs. 1000',
              style: GoogleFonts.outfit(fontSize: 16.sp, fontWeight: FontWeight.w700, color: Colors.white)),
          SizedBox(height: 3.h),
          Text('Quantity: 1',
              style: GoogleFonts.outfit(fontSize: 12.sp, color: Colors.white.withValues(alpha: 0.45))),
        ]),
      ],
    );
  }

  Widget _buildReceiverDetails() {
    return _InfoSection(
      title: 'Voucher Shared on',
      rows: [
        _InfoRow(label: 'Name', value: 'Tanish Shah'),
        _InfoRow(label: 'Phone', value: '+91 89985 89895'),
        _InfoRow(label: 'Email ID', value: 'Sample@gmail.com'),
      ],
    );
  }

  Widget _buildVoucherDetails() {
    return _InfoSection(
      title: 'Voucher Details',
      rows: [
        _InfoRow(label: 'Card Number', value: 'XXXX XXXX XXXX XXXX'),
        _InfoRow(label: 'PIN', value: 'XXXXX'),
      ],
    );
  }

  Widget _buildOrderSummaryCard() {
    return Container(
      padding: EdgeInsets.all(18.r),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Order Summary',
              style: GoogleFonts.outfit(fontSize: 16.sp, fontWeight: FontWeight.w700, color: Colors.white)),
          SizedBox(height: 14.h),
          _buildSummaryRow('Flipkart Voucher', '₹ 1,000', isHeader: true),
          SizedBox(height: 10.h),
          Divider(color: Colors.white.withValues(alpha: 0.10)),
          SizedBox(height: 10.h),
          _buildSummaryRow('Net order Value', '₹ 1,000'),
          SizedBox(height: 7.h),
          _buildSummaryRow('Total Discount value', '-₹50', isDiscount: true),
          SizedBox(height: 7.h),
          _buildSummaryRow('Total Order Value (Inc. all Taxes)', '₹ 950'),
          SizedBox(height: 14.h),
          Divider(color: Colors.white.withValues(alpha: 0.10)),
          SizedBox(height: 12.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('You Paid',
                  style: GoogleFonts.outfit(fontSize: 16.sp, fontWeight: FontWeight.w700, color: Colors.white)),
              Row(children: [
                Text('Rs. 1000  ',
                    style: GoogleFonts.outfit(
                        fontSize: 12.sp,
                        color: Colors.white.withValues(alpha: 0.40),
                        decoration: TextDecoration.lineThrough,
                        decorationColor: Colors.white.withValues(alpha: 0.40))),
                Text('Rs. 950',
                    style: GoogleFonts.outfit(fontSize: 19.sp, fontWeight: FontWeight.w800, color: Colors.white)),
              ]),
            ],
          ),
          SizedBox(height: 12.h),
          Divider(color: Colors.white.withValues(alpha: 0.10)),
          SizedBox(height: 10.h),
          RichText(
            text: TextSpan(
              style: GoogleFonts.outfit(fontSize: 12.5.sp, color: Colors.white.withValues(alpha: 0.55)),
              children: [
                const TextSpan(text: 'Woah! You just received a total '),
                TextSpan(
                    text: 'discount of ₹50',
                    style: GoogleFonts.outfit(
                        fontSize: 12.5.sp, color: const Color(0xFF7B5CF5), fontWeight: FontWeight.w600)),
              ],
            ),
          ),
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

  Widget _buildTabSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          _TabChip(label: 'Term & Conditions', isSelected: _showTerms, onTap: () => setState(() => _showTerms = true)),
          SizedBox(width: 10.w),
          _TabChip(label: 'How to Redeem', isSelected: !_showTerms, onTap: () => setState(() => _showTerms = false)),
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

// ── Shared sub-widgets ────────────────────────────────────────────────────

class _InfoRow {
  final String label;
  final String value;
  const _InfoRow({required this.label, required this.value});
}

class _InfoSection extends StatelessWidget {
  final String title;
  final List<_InfoRow> rows;
  const _InfoSection({required this.title, required this.rows});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: GoogleFonts.outfit(
                fontSize: 13.sp, color: Colors.white.withValues(alpha: 0.45), fontWeight: FontWeight.w500)),
        SizedBox(height: 10.h),
        Wrap(
          spacing: 40.w,
          runSpacing: 10.h,
          children: rows.map((r) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(r.label,
                  style: GoogleFonts.outfit(fontSize: 12.sp, color: Colors.white.withValues(alpha: 0.45))),
              SizedBox(height: 2.h),
              Text(r.value,
                  style: GoogleFonts.outfit(fontSize: 14.sp, fontWeight: FontWeight.w600, color: Colors.white)),
            ],
          )).toList(),
        ),
      ],
    );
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
