import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:optifii/screens/send_gift_card_screen.dart';
import 'buy_now_screen.dart';

// ── Brand Data Model (standalone, no circular import) ───────────────────
class BrandItem {
  final String name;
  final String discount;
  final Color bgColor;
  final Widget logo;
  const BrandItem({
    required this.name,
    required this.discount,
    required this.bgColor,
    required this.logo,
  });
}

class VoucherDetailScreen extends StatefulWidget {
  final dynamic brand;
  const VoucherDetailScreen({super.key, required this.brand});

  @override
  State<VoucherDetailScreen> createState() => _VoucherDetailScreenState();
}

class _VoucherDetailScreenState extends State<VoucherDetailScreen> {
  int? _selectedDenomination;
  int _quantity = 1;
  final TextEditingController _customAmountController = TextEditingController();

  static const _denominations = [500, 1000, 1500, 2000, 2500, 5000];

  static const _bgGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF2D1A6B), Color(0xFF1A1040), Color(0xFF0D0B1E)],
    stops: [0.0, 0.4, 1.0],
  );

  int get _savingsAmount {
    if (_selectedDenomination == null) return 0;
    return (_selectedDenomination! * 0.05).round();
  }

  int get _finalPrice {
    if (_selectedDenomination == null) return 0;
    return _selectedDenomination! - _savingsAmount;
  }

  bool get _hasSelection => _selectedDenomination != null;

  @override
  void dispose() {
    _customAmountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final brandName = widget.brand.name as String;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: _bgGradient),
        child: SafeArea(
          child: Column(
            children: [
              _buildTopBar(context, brandName),
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildVoucherHeader(brandName),
                      SizedBox(height: 16.h),
                      _buildBrandCard(),
                      SizedBox(height: 28.h),
                      _buildDenominationSection(),
                      SizedBox(height: 20.h),
                      _buildCustomAmountField(),
                      SizedBox(height: 24.h),
                      _buildQuantityRow(),
                      if (_hasSelection) ...[
                        SizedBox(height: 24.h),
                        _buildSavingsBanner(),
                      ],
                      SizedBox(height: 120.h),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomSheet: _buildBottomButtons(context),
    );
  }

  Widget _buildTopBar(BuildContext context, String brandName) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 38.w,
              height: 38.h,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 16.sp),
            ),
          ),
          const Spacer(),
          Text(
            'Rewards',
            style: GoogleFonts.outfit(fontSize: 18.sp, fontWeight: FontWeight.w700, color: Colors.white),
          ),
          const Spacer(),
          Container(
            width: 38.w,
            height: 38.h,
            decoration: const BoxDecoration(color: Color(0xFF7B5CF5), shape: BoxShape.circle),
            child: Center(
              child: Text('A',
                  style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16.sp)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVoucherHeader(String brandName) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('$brandName Voucher',
                  style: GoogleFonts.outfit(fontSize: 20.sp, fontWeight: FontWeight.w700, color: Colors.white)),
              SizedBox(height: 4.h),
              Text('Validity: 6 months',
                  style: GoogleFonts.outfit(fontSize: 13.sp, color: Colors.white.withValues(alpha: 0.55))),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('Discount',
                  style: GoogleFonts.outfit(fontSize: 11.sp, color: Colors.white.withValues(alpha: 0.55))),
              Text('3%',
                  style: GoogleFonts.outfit(fontSize: 22.sp, fontWeight: FontWeight.w800, color: Colors.white)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBrandCard() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Container(
        height: 160.h,
        decoration: BoxDecoration(
          color: const Color(0xFF3B63E8),
          borderRadius: BorderRadius.circular(18.r),
        ),
        child: Center(
          child: Container(
            width: 80.w,
            height: 80.h,
            decoration: BoxDecoration(
              color: const Color(0xFFFFCC00),
              borderRadius: BorderRadius.circular(16.r),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFFCC00).withValues(alpha: 0.3),
                  blurRadius: 20,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Center(
              child: Text('f',
                  style: TextStyle(
                      color: const Color(0xFF2874F0),
                      fontSize: 42.sp,
                      fontWeight: FontWeight.bold,
                      fontStyle: FontStyle.italic)),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDenominationSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Enter Denomination',
              style: GoogleFonts.outfit(fontSize: 15.sp, fontWeight: FontWeight.w600, color: Colors.white)),
          SizedBox(height: 14.h),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 2.6,
              crossAxisSpacing: 10.w,
              mainAxisSpacing: 10.h,
            ),
            itemCount: _denominations.length,
            itemBuilder: (context, i) {
              final denom = _denominations[i];
              final isSelected = _selectedDenomination == denom;
              return GestureDetector(
                onTap: () => setState(() => _selectedDenomination = denom),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.white : Colors.white.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(30.r),
                    border: Border.all(
                      color: isSelected ? Colors.white : Colors.white.withValues(alpha: 0.15),
                    ),
                  ),
                  child: Center(
                    child: Text(denom.toString(),
                        style: GoogleFonts.outfit(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: isSelected ? const Color(0xFF1A1040) : Colors.white.withValues(alpha: 0.85))),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCustomAmountField() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 50.h,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.06),
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
            ),
            child: Row(
              children: [
                SizedBox(width: 16.w),
                Expanded(
                  child: TextField(
                    controller: _customAmountController,
                    keyboardType: TextInputType.number,
                    style: GoogleFonts.outfit(color: Colors.white.withValues(alpha: 0.85), fontSize: 14.sp),
                    decoration: InputDecoration(
                      hintText: 'Enter your amount',
                      hintStyle: GoogleFonts.outfit(color: Colors.white.withValues(alpha: 0.35), fontSize: 14.sp),
                      border: InputBorder.none,
                      isDense: true,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    final val = int.tryParse(_customAmountController.text);
                    if (val != null) setState(() => _selectedDenomination = val);
                  },
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Text('Add',
                        style: GoogleFonts.outfit(fontSize: 14.sp, fontWeight: FontWeight.w600, color: Colors.white)),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 6.h),
          Text('Min ₹ 100. Max ₹ 10000.',
              style: GoogleFonts.outfit(fontSize: 11.5.sp, color: Colors.white.withValues(alpha: 0.40))),
        ],
      ),
    );
  }

  Widget _buildQuantityRow() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Quanity:',
              style: GoogleFonts.outfit(fontSize: 16.sp, fontWeight: FontWeight.w600, color: Colors.white)),
          Row(
            children: [
              _QtyButton(icon: Icons.remove, onTap: () { if (_quantity > 1) setState(() => _quantity--); }),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Text('$_quantity',
                    style: GoogleFonts.outfit(fontSize: 18.sp, fontWeight: FontWeight.w700, color: Colors.white)),
              ),
              _QtyButton(icon: Icons.add, onTap: () => setState(() => _quantity++)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSavingsBanner() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: AnimatedOpacity(
        opacity: _hasSelection ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 300),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
          decoration: BoxDecoration(
            color: const Color(0xFF1E1640),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('You Saved Rs. $_savingsAmount',
                  style: GoogleFonts.outfit(fontSize: 15.sp, fontWeight: FontWeight.w600, color: Colors.white)),
              Row(
                children: [
                  Text('Rs. $_selectedDenomination',
                      style: GoogleFonts.outfit(
                          fontSize: 13.sp,
                          color: Colors.white.withValues(alpha: 0.45),
                          decoration: TextDecoration.lineThrough,
                          decorationColor: Colors.white.withValues(alpha: 0.45))),
                  SizedBox(width: 8.w),
                  Text('Rs. $_finalPrice',
                      style: GoogleFonts.outfit(fontSize: 16.sp, fontWeight: FontWeight.w700, color: Colors.white)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomButtons(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 28.h),
      decoration: BoxDecoration(
        color: const Color(0xFF0D0B1E),
        border: Border(top: BorderSide(color: Colors.white.withValues(alpha: 0.08))),
      ),
      child: Row(
        children: [
          Expanded(
            child: _ActionButton(
              label: 'Buy Now',
              isPrimary: true,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const BuyNowScreen())),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: _ActionButton(
              label: 'Send a Gift',
              isPrimary: false,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SendGiftScreen())),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Reusable sub-widgets ─────────────────────────────────────────────────

class _QtyButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _QtyButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 38.w,
        height: 38.h,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.10),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
        ),
        child: Icon(icon, color: Colors.white, size: 18.sp),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String label;
  final bool isPrimary;
  final VoidCallback onTap;
  const _ActionButton({required this.label, required this.isPrimary, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 54.h,
        decoration: BoxDecoration(
          color: isPrimary ? Colors.white : Colors.white.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(30.r),
          border: isPrimary ? null : Border.all(color: Colors.white.withValues(alpha: 0.20)),
        ),
        child: Center(
          child: Text(label,
              style: GoogleFonts.outfit(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w700,
                  color: isPrimary ? const Color(0xFF1A1040) : Colors.white)),
        ),
      ),
    );
  }
}
