import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
              SizedBox(height: 8.h),
              Expanded(child: _buildList(context)),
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
          Text('Order History',
              style: GoogleFonts.outfit(fontSize: 18.sp, fontWeight: FontWeight.w700, color: Colors.white)),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 42.h,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(22.r),
                border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
              ),
              child: Row(children: [
                SizedBox(width: 14.w),
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    style: GoogleFonts.outfit(color: Colors.white, fontSize: 14.sp),
                    decoration: InputDecoration(
                      hintText: 'Search Transaction',
                      hintStyle: GoogleFonts.outfit(
                          color: Colors.white.withValues(alpha: 0.38), fontSize: 14.sp),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(vertical: 10.h),
                    ),
                    onChanged: (v) => setState(() => _query = v),
                  ),
                ),
                Icon(Icons.search, color: Colors.white.withValues(alpha: 0.50), size: 20.sp),
                SizedBox(width: 12.w),
              ]),
            ),
          ),
          SizedBox(width: 10.w),
          Container(
            height: 42.h,
            padding: EdgeInsets.symmetric(horizontal: 14.w),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(22.r),
              border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
            ),
            child: Row(children: [
              Icon(Icons.tune, color: Colors.white.withValues(alpha: 0.70), size: 16.sp),
              SizedBox(width: 5.w),
              Text('Filters',
                  style: GoogleFonts.outfit(fontSize: 13.sp, color: Colors.white.withValues(alpha: 0.70))),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _buildList(BuildContext context) {
    return ListView.separated(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      itemCount: _filtered.length,
      separatorBuilder: (_, __) => Divider(color: Colors.white.withValues(alpha: 0.08), height: 1),
      itemBuilder: (context, i) => _OrderTile(
        order: _filtered[i],
        onTap: () => Navigator.push(
            context, MaterialPageRoute(builder: (_) => const OrderDetailsLifestyleScreen())),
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
        padding: EdgeInsets.symmetric(vertical: 12.h),
        child: Row(
          children: [
            Container(
              width: 48.w,
              height: 48.h,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10.r),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 6)],
              ),
              child: Center(
                child: Text('lifestyle',
                    style: GoogleFonts.outfit(
                        fontSize: 8.5.sp, fontWeight: FontWeight.w700, color: const Color(0xFF1A1040))),
              ),
            ),
            SizedBox(width: 14.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(order.name,
                      style: GoogleFonts.outfit(fontSize: 14.sp, fontWeight: FontWeight.w600, color: Colors.white)),
                  SizedBox(height: 3.h),
                  Text(order.date,
                      style: GoogleFonts.outfit(fontSize: 12.sp, color: Colors.white.withValues(alpha: 0.45))),
                ],
              ),
            ),
            Text(order.amount,
                style: GoogleFonts.outfit(fontSize: 14.sp, fontWeight: FontWeight.w700, color: Colors.white)),
          ],
        ),
      ),
    );
  }
}
