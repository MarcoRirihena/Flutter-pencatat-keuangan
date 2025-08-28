// lib/widgets/transaction_list.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/transaction_provider.dart';
import 'transaction_item.dart';

class TransactionList extends StatelessWidget {
  const TransactionList({super.key});

  @override
  Widget build(BuildContext context) {
    final tp = context.watch<TransactionProvider>();
    final incomes = tp.incomes;
    final expenses = tp.expenses;

    if (tp.items.isEmpty) {
      return const Center(child: Text('Belum ada transaksi. Tekan + untuk tambah.'));
    }

    return ListView(
      padding: const EdgeInsets.only(bottom: 80),
      children: [
        if (incomes.isNotEmpty) ...[
          const Padding(padding: EdgeInsets.all(12), child: Text('Pemasukan', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blue))),
          ...incomes.map((t) => TransactionItem(tx: t)),
        ],
        if (expenses.isNotEmpty) ...[
          const Padding(padding: EdgeInsets.all(12), child: Text('Pengeluaran', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.red))),
          ...expenses.map((t) => TransactionItem(tx: t)),
        ],
      ],
    );
  }
}
