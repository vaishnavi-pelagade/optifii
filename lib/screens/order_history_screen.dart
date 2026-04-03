import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'order_details_lifestyle_screen.dart';

class OrderHistoryScreen extends StatefulWidget {
  const OrderHistoryScreen({super.key});

  @override
  State<OrderHistoryScreen> createState() => _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends State<OrderHistoryScreen> {
  final _searchController = TextEditingController();
  String _query = '';

  static const _bgGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF3B1F7A), Color(0xFF1A1040), Color(0xFF0D0B1E)],
    stops: [0.0, 0.45, 1.0],
  );

  final _orders = [
    _Order('Lifestyle', '11/09/2025', 'Rs. 2500'),
    _Order('Lifestyle', '11/09/2025', 'Rs. 2500'),
    _Order('Lifestyle', '11/09/2025', 'Rs. 2500'),
    _Order('Lifestyle', '11/09/2025', 'Rs. 2500'),
    _Order('Lifestyle', '11/09/2025', 'Rs. 2500'),
    _Order('Lifestyle', '11/09/2025', 'Rs. 2500'),
    _Order('Lifestyle', '11/09/2025', 'Rs. 2500'),
  ];

  List<_Order> get _filtered => _query.isEmpty
      ? _orders
      : _orders.where((o) => o.name.toLowerCase().contains(_query.toLowerCase())).toList();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: _bgGradient),
        child: SafeArea(
          child: Column(
            children: [
              _buildTopBar(context),
              _buildSearchBar(),
              const SizedBox(height: 8),
              Expanded(child: _buildList(context)),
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
              width: 34, height: 34,
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.12), shape: BoxShape.circle),
              child: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 14),
            ),
          ),
          const SizedBox(width: 16),
          Text('Order History', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white)),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 42,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.10),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: Colors.white.withOpacity(0.14)),
              ),
              child: Row(children: [
                const SizedBox(width: 14),
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    style: GoogleFonts.outfit(color: Colors.white, fontSize: 14),
                    decoration: InputDecoration(
                      hintText: 'Search Transaction',
                      hintStyle: GoogleFonts.outfit(color: Colors.white.withOpacity(0.38), fontSize: 14),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                    onChanged: (v) => setState(() => _query = v),
                  ),
                ),
                Icon(Icons.search, color: Colors.white.withOpacity(0.50), size: 20),
                const SizedBox(width: 12),
              ]),
            ),
          ),
          const SizedBox(width: 10),
          Container(
            height: 42,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.10),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: Colors.white.withOpacity(0.14)),
            ),
            child: Row(children: [
              Icon(Icons.tune, color: Colors.white.withOpacity(0.70), size: 16),
              const SizedBox(width: 5),
              Text('Filters', style: GoogleFonts.outfit(fontSize: 13, color: Colors.white.withOpacity(0.70))),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _buildList(BuildContext context) {
    return ListView.separated(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: _filtered.length,
      separatorBuilder: (_, __) => Divider(color: Colors.white.withOpacity(0.08), height: 1),
      itemBuilder: (context, i) => _OrderTile(
        order: _filtered[i],
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const OrderDetailsLifestyleScreen())),
      ),
    );
  }
}

class _Order {
  final String name;
  final String date;
  final String amount;
  const _Order(this.name, this.date, this.amount);
}

class _OrderTile extends StatelessWidget {
  final _Order order;
  final VoidCallback onTap;
  const _OrderTile({required this.order, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            // Lifestyle logo tile
            Container(
              width: 48, height: 48,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.12), blurRadius: 6)],
              ),
              child: Center(
                child: Text('lifestyle', style: GoogleFonts.outfit(fontSize: 8.5, fontWeight: FontWeight.w700, color: const Color(0xFF1A1040))),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(order.name, style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white)),
                  const SizedBox(height: 3),
                  Text(order.date, style: GoogleFonts.outfit(fontSize: 12, color: Colors.white.withOpacity(0.45))),
                ],
              ),
            ),
            Text(order.amount, style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white)),
          ],
        ),
      ),
    );
  }
}