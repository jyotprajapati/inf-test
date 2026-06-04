import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../services/colors.dart';
import '../../../services/responsive_size.dart';
import '../../../services/text_style_util.dart';
import '../controllers/spend_summary_controller.dart';

class SpendSummaryView extends GetView<SpendSummaryController> {
  const SpendSummaryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add_rounded, color: Colors.white),
      ),
      appBar: AppBar(
        title: Text(
          'Spend Summary',
          style: TextStyleUtil.semiBold(
            fontSize: 16.ksp,
            color: AppColors.textPrimary,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_horiz_rounded),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(16.kw, 8.kh, 16.kw, 16.kh),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _HeaderCard(controller: controller),
              SizedBox(height: 18.kh),
              Text(
                'Categories',
                style: TextStyleUtil.bold(
                  fontSize: 15.ksp,
                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(height: 10.kh),
              SizedBox(
                height: 118.kh,
                child: Obx(
                  () => ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: controller.categories.length,
                    separatorBuilder: (context, index) => SizedBox(width: 12.kw),
                    itemBuilder: (context, index) {
                      final category = controller.categories[index];
                      return _CategoryCard(category: category);
                    },
                  ),
                ),
              ),
              SizedBox(height: 16.kh),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Recent transactions',
                      style: TextStyleUtil.bold(
                        fontSize: 15.ksp,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  Text(
                    '${controller.transactions.length} items',
                    style: TextStyleUtil.medium(
                      fontSize: 11.5.ksp,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10.kh),
              Obx(
                () => ListView.separated(
                  itemCount: controller.transactions.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  separatorBuilder: (context, index) => SizedBox(height: 10.kh),
                  itemBuilder: (context, index) {
                    final transaction = controller.transactions[index];
                    return _TransactionTile(transaction: transaction);
                  },
                ),
              ),
              SizedBox(height: 88.kh),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeaderCard extends StatelessWidget {
  const _HeaderCard({required this.controller});

  final SpendSummaryController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(18.kh),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF1E3A8A),
            Color(0xFF2563EB),
            Color(0xFF60A5FA),
          ],
        ),
        borderRadius: BorderRadius.circular(28.kh),
        boxShadow: const [
          BoxShadow(
            color: Color(0x24000000),
            blurRadius: 24,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Monthly spend',
                  style: TextStyleUtil.medium(
                    fontSize: 12.5.ksp,
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
                SizedBox(height: 8.kh),
                Text(
                  _formatMoney(controller.monthlySpend.value),
                  style: TextStyleUtil.bold(
                    fontSize: 26.ksp,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 10.kh),
                Obx(
                  () => Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.kw,
                      vertical: 6.kh,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '${controller.monthlyChangePositive.value ? '+' : '-'}${controller.monthlyChangePercent.value.toStringAsFixed(1)}% vs last month',
                      style: TextStyleUtil.medium(
                        fontSize: 11.5.ksp,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 10.kw),
          Container(
            width: 72.kw,
            height: 72.kw,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(22.kh),
            ),
            child: const Icon(
              Icons.account_balance_wallet_rounded,
              color: Colors.white,
              size: 36,
            ),
          ),
        ],
      ),
    );
  }

  String _formatMoney(double value) {
    final intPart = value.toStringAsFixed(0);
    final buffer = StringBuffer();
    final chars = intPart.split('');
    for (var i = 0; i < chars.length; i++) {
      final indexFromEnd = chars.length - i;
      buffer.write(chars[i]);
      if (indexFromEnd > 1 &&
          (indexFromEnd - 1) % 3 == 0 &&
          i != chars.length - 1) {
        buffer.write(',');
      }
    }
    return '₹${buffer.toString()}';
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({required this.category});

  final CategorySpend category;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 176.kw,
      padding: EdgeInsets.all(12.kh),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white,
            Color(category.color).withValues(alpha: 0.32),
          ],
        ),
        borderRadius: BorderRadius.circular(22.kh),
        border: Border.all(color: AppColors.border.withValues(alpha: 0.9)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0C000000),
            blurRadius: 16,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 44.kw,
            height: 44.kw,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Color(category.color),
              borderRadius: BorderRadius.circular(16.kh),
            ),
            child: Text(
              category.icon,
              style: TextStyle(fontSize: 18.ksp),
            ),
          ),
          SizedBox(width: 12.kw),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  category.name,
                  style: TextStyleUtil.semiBold(
                    fontSize: 12.5.ksp,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 4.kh),
                Text(
                  '₹${category.amount.toStringAsFixed(0)}',
                  style: TextStyleUtil.bold(
                    fontSize: 13.ksp,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TransactionTile extends StatelessWidget {
  const _TransactionTile({required this.transaction});

  final SpendTransaction transaction;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14.kh),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18.kh),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 42.kw,
            height: 42.kw,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFFF3F4F6),
              borderRadius: BorderRadius.circular(14.kh),
            ),
            child: Text(
              transaction.icon,
              style: TextStyle(fontSize: 17.ksp),
            ),
          ),
          SizedBox(width: 12.kw),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.title,
                  style: TextStyleUtil.semiBold(
                    fontSize: 12.8.ksp,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 3.kh),
                Text(
                  '${transaction.subtitle} • ${transaction.dateLabel}',
                  style: TextStyleUtil.regular(
                    fontSize: 11.2.ksp,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 8.kw),
          Text(
            '${transaction.amount < 0 ? '-' : '+'}₹${transaction.amount.abs().toStringAsFixed(0)}',
            style: TextStyleUtil.semiBold(
              fontSize: 12.5.ksp,
              color: transaction.amount < 0 ? const Color(0xFFDC2626) : AppColors.success,
            ),
          ),
        ],
      ),
    );
  }
}
