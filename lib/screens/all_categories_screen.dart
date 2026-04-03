import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AllCategoriesScreen extends StatefulWidget {
  const AllCategoriesScreen({super.key});

  @override
  State<AllCategoriesScreen> createState() => _AllCategoriesScreenState();
}

class _AllCategoriesScreenState extends State<AllCategoriesScreen> {
  final _searchController = TextEditingController();
  String _query = '';

  static const _bgGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF3B1F7A), Color(0xFF1A1040), Color(0xFF0D0B1E)],
    stops: [0.0, 0.45, 1.0],
  );

  final _allCategories = [
    'Lifestyle', 'Lifestyle', 'Lifestyle', 'Lifestyle',
    'Lifestyle', 'Lifestyle', 'Lifestyle', 'Lifestyle',
    'Quick Commerce', 'Entertainment', 'Fashion', 'Electronics',
    'Travel', 'Food & Dining', 'Beauty', 'Sports',
  ];

  List<String> get _filtered => _query.isEmpty
      ? _allCategories
      : _allCategories.where((c) => c.toLowerCase().contains(_query.toLowerCase())).toList();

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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopBar(context),
              _buildSearchBar(),
              const SizedBox(height: 8),
              Expanded(child: _buildList()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Row(children: [
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            width: 34, height: 34,
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.12), shape: BoxShape.circle),
            child: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 14),
          ),
        ),
        const SizedBox(width: 16),
        Text('All Categories', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white)),
      ]),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        height: 42,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.10),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: Colors.white.withOpacity(0.14)),
        ),
        child: Row(children: [
          const SizedBox(width: 14),
          Icon(Icons.arrow_back_ios_new, color: Colors.white.withOpacity(0.40), size: 13),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: _searchController,
              style: GoogleFonts.outfit(color: Colors.white, fontSize: 14),
              decoration: InputDecoration(
                hintText: 'Search Category',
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
    );
  }

  Widget _buildList() {
    return ListView.separated(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: _filtered.length,
      separatorBuilder: (_, __) => Divider(color: Colors.white.withOpacity(0.08), height: 1),
      itemBuilder: (context, i) => _CategoryListTile(label: _filtered[i]),
    );
  }
}

class _CategoryListTile extends StatelessWidget {
  final String label;
  const _CategoryListTile({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.w500, color: Colors.white)),
          Icon(Icons.chevron_right, color: Colors.white.withOpacity(0.35), size: 20),
        ],
      ),
    );
  }
}