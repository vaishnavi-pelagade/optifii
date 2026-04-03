import 'package:flutter/material.dart';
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
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 8),
                      _buildOrderSummaryCard(),
                      const SizedBox(height: 16),
                      _buildProceedButton(context),
                      const SizedBox(height: 20),
                      _buildVoucherPreviewCard(),
                      const SizedBox(height: 24),
                      _buildTabSection(),
                      const SizedBox(height: 40),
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
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 36, height: 36,
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.12), shape: BoxShape.circle),
              child: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 15),
            ),
          ),
          const SizedBox(width: 16),
          Text('Rewards', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white)),
        ],
      ),
    );
  }

  Widget _buildOrderSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.07),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.10)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Order Summary', style: GoogleFonts.outfit(fontSize: 17, fontWeight: FontWeight.w700, color: Colors.white)),
          const SizedBox(height: 16),
          _buildSummaryRow('Flipkart voucher', '₹ 1,000', isHeader: true),
          const SizedBox(height: 12),
          _buildDivider(),
          const SizedBox(height: 12),
          _buildSummaryRow('Net order Value', '₹ 1,000'),
          const SizedBox(height: 8),
          _buildSummaryRow('Total Discount value', '-₹50', isDiscount: true),
          const SizedBox(height: 8),
          _buildSummaryRow('Total Order Value (Inc. all Taxes)', '₹ 950'),
          const SizedBox(height: 16),
          _buildDivider(),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('You Pay', style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
              Row(children: [
                Text('Rs. 1000  ', style: GoogleFonts.outfit(fontSize: 13, color: Colors.white.withOpacity(0.40),
                    decoration: TextDecoration.lineThrough, decorationColor: Colors.white.withOpacity(0.40))),
                Text('Rs. 950', style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w800, color: Colors.white)),
              ]),
            ],
          ),
          const SizedBox(height: 14),
          _buildDivider(),
          const SizedBox(height: 12),
          Row(children: [
            const Icon(Icons.bolt, color: Color(0xFFFFD700), size: 16),
            const SizedBox(width: 4),
            RichText(
              text: TextSpan(
                style: GoogleFonts.outfit(fontSize: 12.5, color: Colors.white.withOpacity(0.6)),
                children: [
                  const TextSpan(text: 'Woah! You just received a total '),
                  TextSpan(text: 'discount of ₹50', style: GoogleFonts.outfit(fontSize: 12.5, color: const Color(0xFF7B5CF5), fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          ]),
          const SizedBox(height: 10),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(Icons.lock_outline, size: 13, color: Colors.white.withOpacity(0.40)),
            const SizedBox(width: 4),
            Text('Safe & secure payment', style: GoogleFonts.outfit(fontSize: 11.5, color: Colors.white.withOpacity(0.40))),
            const SizedBox(width: 6),
            // Razorpay logo placeholder
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.12), borderRadius: BorderRadius.circular(6)),
              child: Text('razorpay', style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white.withOpacity(0.70))),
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
          child: Text(label, style: GoogleFonts.outfit(
            fontSize: isHeader ? 14 : 13,
            fontWeight: isHeader ? FontWeight.w600 : FontWeight.w400,
            color: Colors.white.withOpacity(isHeader ? 0.9 : 0.6),
          )),
        ),
        Text(value, style: GoogleFonts.outfit(
          fontSize: isHeader ? 14 : 13,
          fontWeight: isHeader ? FontWeight.w600 : FontWeight.w500,
          color: isDiscount ? const Color(0xFF5FC88F) : Colors.white.withOpacity(0.85),
        )),
      ],
    );
  }

  Widget _buildDivider() {
    return Divider(color: Colors.white.withOpacity(0.10), height: 1);
  }

  Widget _buildProceedButton(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const PaymentSuccessScreen()),
        (route) => route.isFirst,
      ),
      child: Container(
        width: double.infinity, height: 54,
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30)),
        child: Center(child: Text('Proceed to Pay', style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF1A1040)))),
      ),
    );
  }

  Widget _buildVoucherPreviewCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1640),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Row(
        children: [
          Container(
            width: 62, height: 62,
            decoration: BoxDecoration(color: const Color(0xFF3B63E8), borderRadius: BorderRadius.circular(12)),
            child: const Center(child: Text('f', style: TextStyle(color: Color(0xFFFFCC00), fontSize: 34, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic))),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Flipkart Voucher', style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.w700, color: Colors.white)),
              const SizedBox(height: 2),
              Text('Quantity: 1', style: GoogleFonts.outfit(fontSize: 12, color: Colors.white.withOpacity(0.5))),
            ]),
          ),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text('Rs. 1000', style: GoogleFonts.outfit(fontSize: 12, color: Colors.white.withOpacity(0.40), decoration: TextDecoration.lineThrough, decorationColor: Colors.white.withOpacity(0.40))),
            Text('Rs. 950', style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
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
          const SizedBox(width: 10),
          _TabChip(label: 'How to Redeem', isSelected: false),
        ]),
        const SizedBox(height: 16),
        Text(_lipsumShort, style: GoogleFonts.outfit(fontSize: 12.5, color: Colors.white.withOpacity(0.50), height: 1.6)),
        const SizedBox(height: 12),
        Text(_lipsumShort, style: GoogleFonts.outfit(fontSize: 12.5, color: Colors.white.withOpacity(0.50), height: 1.6)),
        const SizedBox(height: 12),
        Text(_lipsumShort, style: GoogleFonts.outfit(fontSize: 12.5, color: Colors.white.withOpacity(0.50), height: 1.6)),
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
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? Colors.white.withOpacity(0.15) : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(isSelected ? 0.25 : 0.12)),
      ),
      child: Text(label, style: GoogleFonts.outfit(fontSize: 13, fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400, color: Colors.white.withOpacity(isSelected ? 1.0 : 0.55))),
    );
  }
}