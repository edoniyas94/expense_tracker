import 'package:expense_tracker/core/format_amount.dart';
import 'package:flutter/material.dart';

import '../core/format_date.dart';
import '../core/constants.dart';

import '../models/transaction_item.dart';

class TransactionTile extends StatelessWidget {
  final TransactionItem transaction;

  const TransactionTile({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    final t = transaction;
    final isIncome = t.amount > 0;
    final text = isIncome
        ? '+${formatAmount(t.amount, decimals: 2)}'
        : formatAmount(t.amount, decimals: 2);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          // gradient icon box
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: t.category.colors),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(t.category.icon, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 12),
          // title + subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${t.category.name} · ${formatDate(t.date)}',
                  style: const TextStyle(color: AppColors.muted, fontSize: 12),
                ),
              ],
            ),
          ),
          // amount
          Text(
            '$text $currencyCode',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 15,
              color: isIncome ? AppColors.income : AppColors.expense,
            ),
          ),
        ],
      ),
    );
  }
}
