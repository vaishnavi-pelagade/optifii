import 'package:flutter/material.dart';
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
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 8),
                      _buildBrandCard(),
                      const SizedBox(height: 20),
                      _buildVoucherInfo(),
                      const SizedBox(height: 20),
                      _buildReceiverDetails(),
                      const SizedBox(height: 20),
                      _buildVoucherDetails(),
                      const SizedBox(height: 20),
                      _buildOrderSummaryCard(),
                      const SizedBox(height: 20),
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
          Text('Order Details', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white)),
        ],
      ),
    );
  }

  Widget _buildBrandCard() {
    return Container(
      height: 130,
      decoration: BoxDecoration(color: const Color(0xFF3B63E8), borderRadius: BorderRadius.circular(16)),
      child: Center(
        child: Container(
          width: 72, height: 72,
          decoration: BoxDecoration(
            color: const Color(0xFFFFCC00),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [BoxShadow(color: const Color(0xFFFFCC00).withOpacity(0.3), blurRadius: 20)],
          ),
          child: const Center(child: Text('f', style: TextStyle(color: Color(0xFF2874F0), fontSize: 40, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic))),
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
          Text('Flipkart Voucher', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white)),
          const SizedBox(height: 3),
          Text('Purchased on: 31/10/2025', style: GoogleFonts.outfit(fontSize: 12, color: Colors.white.withOpacity(0.45))),
        ]),
        Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Text('Rs. 1000', style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
          const SizedBox(height: 3),
          Text('Quantity: 1', style: GoogleFonts.outfit(fontSize: 12, color: Colors.white.withOpacity(0.45))),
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
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.07),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.10)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Order Summary', style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
          const SizedBox(height: 14),
          _buildSummaryRow('Flipkart Voucher', '₹ 1,000', isHeader: true),
          const SizedBox(height: 10),
          Divider(color: Colors.white.withOpacity(0.10)),
          const SizedBox(height: 10),
          _buildSummaryRow('Net order Value', '₹ 1,000'),
          const SizedBox(height: 7),
          _buildSummaryRow('Total Discount value', '-₹50', isDiscount: true),
          const SizedBox(height: 7),
          _buildSummaryRow('Total Order Value (Inc. all Taxes)', '₹ 950'),
          const SizedBox(height: 14),
          Divider(color: Colors.white.withOpacity(0.10)),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('You Paid', style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
              Row(children: [
                Text('Rs. 1000  ', style: GoogleFonts.outfit(fontSize: 12, color: Colors.white.withOpacity(0.40),
                    decoration: TextDecoration.lineThrough, decorationColor: Colors.white.withOpacity(0.40))),
                Text('Rs. 950', style: GoogleFonts.outfit(fontSize: 19, fontWeight: FontWeight.w800, color: Colors.white)),
              ]),
            ],
          ),
          const SizedBox(height: 12),
          Divider(color: Colors.white.withOpacity(0.10)),
          const SizedBox(height: 10),
          RichText(
            text: TextSpan(
              style: GoogleFonts.outfit(fontSize: 12.5, color: Colors.white.withOpacity(0.55)),
              children: [
                const TextSpan(text: 'Woah! You just received a total '),
                TextSpan(text: 'discount of ₹50', style: GoogleFonts.outfit(fontSize: 12.5, color: const Color(0xFF7B5CF5), fontWeight: FontWeight.w600)),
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
        Expanded(child: Text(label, style: GoogleFonts.outfit(fontSize: isHeader ? 14 : 13, fontWeight: isHeader ? FontWeight.w600 : FontWeight.w400, color: Colors.white.withOpacity(isHeader ? 0.9 : 0.6)))),
        Text(value, style: GoogleFonts.outfit(fontSize: isHeader ? 14 : 13, fontWeight: isHeader ? FontWeight.w600 : FontWeight.w500, color: isDiscount ? const Color(0xFF5FC88F) : Colors.white.withOpacity(0.85))),
      ],
    );
  }

  Widget _buildTabSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          _TabChip(label: 'Term & Conditions', isSelected: _showTerms, onTap: () => setState(() => _showTerms = true)),
          const SizedBox(width: 10),
          _TabChip(label: 'How to Redeem', isSelected: !_showTerms, onTap: () => setState(() => _showTerms = false)),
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
        Text(title, style: GoogleFonts.outfit(fontSize: 13, color: Colors.white.withOpacity(0.45), fontWeight: FontWeight.w500)),
        const SizedBox(height: 10),
        Wrap(
          spacing: 40,
          runSpacing: 10,
          children: rows.map((r) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(r.label, style: GoogleFonts.outfit(fontSize: 12, color: Colors.white.withOpacity(0.45))),
              const SizedBox(height: 2),
              Text(r.value, style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white)),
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
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white.withOpacity(0.15) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withOpacity(isSelected ? 0.25 : 0.12)),
        ),
        child: Text(label, style: GoogleFonts.outfit(fontSize: 13, fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400, color: Colors.white.withOpacity(isSelected ? 1.0 : 0.55))),
      ),
    );
  }
}