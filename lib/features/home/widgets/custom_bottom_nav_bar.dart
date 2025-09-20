import 'package:cardinal_quotes/core/theme/const/app_colors.dart';
import 'package:cardinal_quotes/core/theme/const/image_path.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: const BoxDecoration(
        color: Color(0xFFF5E6D3),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildNavItem(ImagePath.home, "Home", true),
          _buildNavItem(ImagePath.sounds, "Sounds", false),
          _buildNavItem(ImagePath.soul, "Soul", false),
          _buildNavItem(ImagePath.top, "Top", false),
          _buildNavItem(ImagePath.more, "More", false),
        ],
      ),
    );
  }

  Widget _buildNavItem(String ImagePath, String label, bool isSelected) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          ImagePath,
          color: isSelected ? AppColors.bgColor : AppColors.accentColor,
          width: 26,
          height: 26,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: isSelected ? AppColors.bgColor : AppColors.accentColor,
            fontSize: 16,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
          // color: isSelected ? AppColors.bgColor : AppColors.accentColor,
          //   size: 26,
        ),
        
        ),
      ],
    );
  }
}