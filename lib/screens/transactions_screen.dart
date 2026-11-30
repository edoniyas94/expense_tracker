import 'package:flutter/material.dart';

import '../core/constants.dart';
import '../models/transaction_item.dart';
import '../widgets/transaction_tile.dart';

class TransactionsScreen extends StatefulWidget {
  final List<TransactionItem> transactions;
  final void Function(TransactionItem) onDelete;

  const TransactionsScreen({
    super.key,
    required this.transactions,
    required this.onDelete,
  });

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  String _filter = 'All';
  String _query = '';
  final Set<String> _deleted = {};

  // the list after filter + search are applied
  List<TransactionItem> get _filtered {
    return widget.transactions.where((t) {
      if (_deleted.contains(t.id)) return false;
      final matchesType =
          _filter == 'All' ||
          (_filter == 'Income' && t.amount > 0) ||
          (_filter == 'Expenses' && t.amount < 0);
      final matchesSearch = t.title.toLowerCase().contains(
        _query.toLowerCase(),
      );
      return matchesType && matchesSearch;
    }).toList();
  }

  Widget _chip(String label) {
    final selected = _filter == label;
    return GestureDetector(
      onTap: () => setState(() => _filter = label),
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          gradient: selected ? appGradient : null,
          color: selected ? null : Colors.white,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: selected ? Colors.white : AppColors.muted,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = _filtered;

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.fromLTRB(22, 64, 22, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Transactions',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 16),
            TextField(
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: 'Search transactions',
                prefixIcon: const Icon(Icons.search, color: AppColors.muted),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 14),
            Row(children: [_chip('All'), _chip('Income'), _chip('Expenses')]),
            const SizedBox(height: 16),
            Expanded(
              child: items.isEmpty
                  ? const Center(child: Text('No transactions found'))
                  : ListView.builder(
                      padding: const EdgeInsets.only(bottom: 80),
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                        final item = items[index];
                        return Dismissible(
                          key: ObjectKey(item),
                          direction:
                              DismissDirection.endToStart, // swipe left only
                          onDismissed: (_) {
                            setState(() => _deleted.add(item.id));
                            widget.onDelete(item);
                          },
                          background: Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.only(right: 24),
                            alignment: Alignment.centerRight,
                            decoration: BoxDecoration(
                              color: AppColors.expense,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: const Icon(
                              Icons.delete_outline,
                              color: Colors.white,
                            ),
                          ),
                          child: TransactionTile(transaction: item),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
