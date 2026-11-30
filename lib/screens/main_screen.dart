import 'package:flutter/material.dart';

import '../core/constants.dart';
import '../models/transaction_item.dart';
import '../services/transaction_service.dart';
import '../widgets/app_bottom_nav.dart';
import 'add_transaction_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';
import 'reports_screen.dart';
import 'transactions_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _index = 0;

  final _service = TransactionService();
  late final Stream<List<TransactionItem>> _stream = _service.watch();

  List<Widget> _pages(List<TransactionItem> transactions) => [
    HomeScreen(transactions: transactions),
    TransactionsScreen(
      transactions: transactions,
      onDelete: _deleteTransaction,
    ),
    ReportsScreen(transactions: transactions),
    const ProfileScreen(),
  ];

  Future<void> _openAdd() async {
    final item = await Navigator.push<TransactionItem>(
      context,
      MaterialPageRoute(builder: (_) => const AddTransactionScreen()),
    );
    if (item != null) {
      await _service.add(item);
    }
  }

  void _deleteTransaction(TransactionItem item) {
    _service.delete(item.id);
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: currencyNotifier,
      builder: (context, currency, child) {
        return StreamBuilder<List<TransactionItem>>(
          stream: _stream,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Scaffold(
                body: Center(child: Text('Error: ${snapshot.error}')),
              );
            }
            if (!snapshot.hasData) {
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            }

            final transactions = snapshot.data!;

            return Scaffold(
              body: _pages(transactions)[_index],
              floatingActionButton: _index == 1
                  ? FloatingActionButton(
                      backgroundColor: AppColors.violet,
                      onPressed: _openAdd,
                      child: const Icon(Icons.add, color: Colors.white),
                    )
                  : null,
              bottomNavigationBar: AppBottomNav(
                currentIndex: _index,
                onTap: (i) => setState(() => _index = i),
              ),
            );
          },
        );
      },
    );
  }
}
