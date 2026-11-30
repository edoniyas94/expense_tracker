import 'package:expense_tracker/core/constants.dart';
import 'package:expense_tracker/core/format_amount.dart';
import 'package:expense_tracker/models/transaction_item.dart';
import 'package:flutter/material.dart';

import '../widgets/gradient_header.dart';

import '../widgets/transaction_tile.dart';

import '../widgets/summary_tile.dart';

import 'package:firebase_auth/firebase_auth.dart';

class HomeScreen extends StatelessWidget {
  final List<TransactionItem> transactions;

  const HomeScreen({super.key, required this.transactions});

  @override
  Widget build(BuildContext context) {
    double income = 0;
    double expenses = 0;
    for (final t in transactions) {
      if (t.amount > 0) {
        income += t.amount;
      } else {
        expenses += -t.amount;
      }
    }
    final balance = income - expenses;

    final user = FirebaseAuth.instance.currentUser;
    final fullName = user?.displayName ?? '';
    final firstName = fullName.isEmpty ? 'there' : fullName.split(' ').first;
    final letter = fullName.isEmpty ? 'U' : fullName[0].toUpperCase();

    final hour = DateTime.now().hour;
    final greeting = hour < 12
        ? 'Good morning'
        : hour < 18
        ? 'Good afternoon'
        : 'Good evening';

    return Scaffold(
      body: Column(
        children: [
          GradientHeader(
            height: 310,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 70, 24, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // greeting + avatar
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            greeting,
                            style: const TextStyle(color: Colors.white70),
                          ),
                          Text(
                            firstName,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.white24,
                        child: Text(
                          letter,
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  // balance
                  const Text(
                    'Total balance',
                    style: TextStyle(color: Colors.white70),
                  ),
                  Text(
                    '${formatAmount(balance)} $currencyCode',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 38,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 7),
                  // income + expenses
                  Row(
                    children: [
                      Expanded(
                        child: SummaryTile(
                          label: 'Income',
                          amount: formatAmount(income),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: SummaryTile(
                          label: 'Expenses',
                          amount: formatAmount(expenses),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 22, 22, 14),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Recent transactions',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
            ),
          ),
          Expanded(
            child: transactions.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.receipt_long_outlined,
                          size: 48,
                          color: AppColors.muted,
                        ),
                        SizedBox(height: 10),
                        Text(
                          'No recent transactions',
                          style: TextStyle(
                            color: AppColors.muted,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 22),
                    itemCount: transactions.length,
                    itemBuilder: (context, index) {
                      return TransactionTile(transaction: transactions[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
