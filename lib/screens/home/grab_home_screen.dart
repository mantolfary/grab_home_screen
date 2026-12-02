import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'widgets/feed_grid.dart';
import 'widgets/grab_app_bar.dart';
import 'widgets/grab_bottom_nav_bar.dart';
import 'widgets/promo_banner_section.dart';
import 'widgets/quick_action_cards.dart';
import 'widgets/services_grid.dart';

class GrabHomeScreen extends StatefulWidget {
  const GrabHomeScreen({super.key});

  @override
  State<GrabHomeScreen> createState() => _GrabHomeScreenState();
}

class _GrabHomeScreenState extends State<GrabHomeScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _isBottomBarVisible = true;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final direction = _scrollController.position.userScrollDirection;
    if (direction == ScrollDirection.reverse && _isBottomBarVisible) {
      setState(() => _isBottomBarVisible = false);
    } else if (direction == ScrollDirection.forward && !_isBottomBarVisible) {
      setState(() => _isBottomBarVisible = true);
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        controller: _scrollController,
        slivers: const [
          GrabAppBar(),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 16),
                ServicesGrid(),
                SizedBox(height: 16),
                QuickActionCards(),
                SizedBox(height: 22),
                PromoBannerSection(),
                SizedBox(height: 16),
                FeedGrid(),
                SizedBox(height: 80),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: _buildFloatingBagButton(),
      bottomNavigationBar: GrabBottomNavBar(
        isVisible: _isBottomBarVisible,
        selectedIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
      ),
    );
  }

  Widget _buildFloatingBagButton() {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          const Icon(
            Icons.shopping_bag_outlined,
            color: Colors.black87,
            size: 26,
          ),
          Positioned(
            top: 10,
            right: 10,
            child: Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}