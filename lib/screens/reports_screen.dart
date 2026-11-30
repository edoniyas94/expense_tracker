import 'package:expense_tracker/core/format_amount.dart';
import 'package:flutter/material.dart';

import '../models/category.dart';
import '../models/transaction_item.dart';
import '../widgets/category_bar.dart';
import '../widgets/gradient_header.dart';
import '../widgets/summary_tile.dart';

class ReportsScreen extends StatelessWidget {
  final List<TransactionItem> transactions;

  const ReportsScreen({super.key, required this.transactions});

  @override
  Widget build(BuildContext context) {
    // totals
    double income = 0;
    double spent = 0;
    final Map<Category, double> byCategory = {};

    for (final t in transactions) {
      if (t.amount > 0) {
        income += t.amount;
      } else {
        spent += -t.amount;
        byCategory[t.category] = (byCategory[t.category] ?? 0) - t.amount;
      }
    }

    final savedPercent = income > 0 ? (income - spent) / income * 100 : 0;

    // biggest category first
    final entries = byCategory.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return Scaffold(
      body: Column(
        children: [
          GradientHeader(
            height: 250,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 70, 24, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Reports',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: SummaryTile(
                          label: 'Spent',
                          amount: formatAmount(spent),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: SummaryTile(
                          label: 'Saved',
                          amount: '${savedPercent.round()}%',
                          showCurrency: false,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(22),
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: entries.isEmpty
                      ? const Text('No expenses yet')
                      : Column(
                          children: entries
                              .map(
                                (e) => CategoryBar(
                                  category: e.key,
                                  amount: e.value,
                                  share: e.value / spent,
                                ),
                              )
                              .toList(),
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
