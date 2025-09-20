import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TopNavigation extends StatelessWidget {
  const TopNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          // Menu button
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Image.asset(
              "assets/images/menu.png",
              width: 24,
              height: 24,
              color: Colors.white, // optional: tint color
            ),
          ),
          const SizedBox(width: 12),

          // Navigation tabs
          Expanded(
            child: Row(
              children: [
                _buildNavTab("assets/icons/fire.png", "Popular", true),
                const SizedBox(width: 8),
                _buildNavTab("assets/icons/new.png", "Latest", false),
                const SizedBox(width: 8),
                _buildNavTab("assets/icons/sad.png", "Groups", false),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavTab(String iconPath, String title, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected
            ? const Color(0xFFF5E6D3)
            : Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            iconPath,
            width: 20,
            height: 20,
            color: isSelected ? const Color(0xff591A0E) : Colors.white,
          ),
          const SizedBox(width: 4),
          Text(
            title,
            style: TextStyle(
              color: isSelected ? const Color(0xff591A0E) : Colors.white,
              fontWeight: FontWeight.w400,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
