import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_colors.dart';
import '../controllers/navigation_controller.dart';

class CustomBottomNavigation extends StatelessWidget {
  const CustomBottomNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final NavigationController navController = Get.find<NavigationController>();

    return Container(
      decoration: BoxDecoration(
        color: AppColor.whiteColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Container(
        height: 70,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(
            navController.navigationItems.length,
            (index) => _buildNavItem(navController, index),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(NavigationController navController, int index) {
    final item = navController.navigationItems[index];
    final isActive = navController.isActive(index);

    return GestureDetector(
      onTap: () => navController.changeIndex(index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        height: 50,
        width: 50,
        decoration: BoxDecoration(
          color: isActive
              ? AppColor.lightGreenConstant.withOpacity(0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon with animation
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              child: Icon(
                isActive ? item.activeIcon : item.icon,
                color:
                    isActive ? AppColor.lightGreenConstant : AppColor.lightGry,
                size: isActive ? 24 : 22,
              ),
            ),
            const SizedBox(height: 4),
            // Label
            // Text(
            //   item.label,
            //   style: AppTextStyle.pRegular.copyWith(
            //     fontSize: 11,
            //     color:
            //         isActive ? AppColor.lightGreenConstant : AppColor.lightGry,
            //     fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
            //   ),
            // ),
            // Active indicator dot
            if (isActive)
              Container(
                margin: const EdgeInsets.only(top: 2),
                width: 4,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColor.lightGreenConstant,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
