import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../services/colors.dart';
import '../../../services/custom_button.dart';
import '../../../services/custom_textfield.dart';
import '../../../services/responsive_size.dart';
import '../../../services/text_style_util.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: Text(
          'inf_task',
          style: TextStyleUtil.semiBold(
            fontSize: 15.ksp,
            color: AppColors.textPrimary,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none_rounded),
          ),
          SizedBox(width: 2.kw),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(16.kw, 10.kh, 16.kw, 18.kh),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(18.kh),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.primary,
                      Color(0xFF5B8CFF),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(24.kh),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'GetX Boilerplate',
                      style: TextStyleUtil.bold(
                        fontSize: 18.ksp,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 6.kh),
                    Text(
                      'Responsive structure, shared utilities, routes, bindings, and clean module separation.',
                      style: TextStyleUtil.regular(
                        fontSize: 12.2.ksp,
                        color: Colors.white.withValues(alpha: 0.92),
                        height: 1.4,
                      ),
                    ),
                    SizedBox(height: 14.kh),
                    const CustomTextField(
                      hintText: 'Search starter modules',
                    ),
                  ],
                ),
              ),
              SizedBox(height: 18.kh),
              Text(
                'Starter modules',
                style: TextStyleUtil.bold(
                  fontSize: 15.ksp,
                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(height: 10.kh),
              Obx(
                () => Column(
                  children: [
                    _FeatureCard(
                      title: 'Responsive layout',
                      subtitle: 'Built with reusable size helpers for quick adaptation.',
                      icon: Icons.aspect_ratio_rounded,
                      selected: controller.selectedIndex.value == 0,
                      onTap: () => controller.selectCard(0),
                    ),
                    SizedBox(height: 12.kh),
                    _FeatureCard(
                      title: 'GetX routing',
                      subtitle: 'Ready-to-use route and binding structure for modules.',
                      icon: Icons.route_rounded,
                      selected: controller.selectedIndex.value == 1,
                      onTap: () => controller.selectCard(1),
                    ),
                    SizedBox(height: 12.kh),
                    _FeatureCard(
                      title: 'Shared widgets',
                      subtitle: 'Common button and textfield helpers for faster screens.',
                      icon: Icons.widgets_rounded,
                      selected: controller.selectedIndex.value == 2,
                      onTap: () => controller.selectCard(2),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 18.kh),
              CustomButton(
                title: 'Continue',
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20.kh),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: EdgeInsets.all(16.kh),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20.kh),
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.border,
              width: selected ? 1.3 : 1,
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x0D000000),
                blurRadius: 16,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 44.kw,
                height: 44.kw,
                decoration: BoxDecoration(
                  color: selected ? AppColors.primaryLight : const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(14.kh),
                ),
                child: Icon(
                  icon,
                  color: selected ? AppColors.primary : AppColors.textSecondary,
                ),
              ),
              SizedBox(width: 12.kw),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyleUtil.semiBold(
                        fontSize: 13.5.ksp,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: 4.kh),
                    Text(
                      subtitle,
                      style: TextStyleUtil.regular(
                        fontSize: 11.5.ksp,
                        color: AppColors.textSecondary,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
