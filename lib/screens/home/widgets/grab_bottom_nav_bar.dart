import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class GrabBottomNavBar extends StatelessWidget {
  final bool isVisible;
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const GrabBottomNavBar({
    super.key,
    required this.isVisible,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      height: isVisible ? kBottomNavigationBarHeight + 10 : 0,
      child: Wrap(
        children: [
          BottomNavigationBar(
            currentIndex: selectedIndex,
            onTap: onTap,
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white,
            selectedItemColor: AppColors.primaryGreen,
            unselectedItemColor: Colors.black54,
            selectedFontSize: 12,
            unselectedFontSize: 12,
            items: [
              const BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Stack(
                  children: [
                    const Icon(Icons.explore_outlined),
                    Positioned(
                      right: 0,
                      top: 0,
                      child: Container(
                        width: 7,
                        height: 7,
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ],
                ),
                label: 'Moments',
              ),
              const BottomNavigationBarItem(
                icon: Icon(Icons.account_balance_wallet_outlined),
                label: 'Payment',
              ),
              const BottomNavigationBarItem(
                icon: Icon(Icons.receipt_long_outlined),
                label: 'Activity',
              ),
              BottomNavigationBarItem(
                icon: Badge(
                  label: const Text('2'),
                  backgroundColor: Colors.red,
                  child: const Icon(Icons.chat_bubble_outline),
                ),
                label: 'Messages',
              ),
            ],
          ),
        ],
      ),
    );
  }
}