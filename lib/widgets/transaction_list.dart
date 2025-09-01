import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/transaction_provider.dart';
import 'transaction_item.dart';
import '../screens/add_transaction_screen.dart';

class TransactionList extends StatelessWidget {
  const TransactionList({super.key});

  @override
  Widget build(BuildContext context) {
    final tp = context.watch<TransactionProvider>();

    if (!tp.isReady) {
      return const Center(child: CircularProgressIndicator());
    }

    final incomes = tp.incomes;
    final expenses = tp.expenses;

    if (tp.all.isEmpty) {
      return const Center(child: Text('Belum ada transaksi. Tekan + untuk tambah.'));
    }

    return ListView(
      padding: const EdgeInsets.only(bottom: 80, top: 8),
      children: [
        if (incomes.isNotEmpty) ...[
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text('Pemasukan', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blue)),
          ),
          ...incomes.map((t) => TransactionItem(
                tx: t,
                onEdit: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AddTransactionScreen(editTx: t))),
                onDelete: () => tp.remove(t.id),
              )),
        ],
        if (expenses.isNotEmpty) ...[
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text('Pengeluaran', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.red)),
          ),
          ...expenses.map((t) => TransactionItem(
                tx: t,
                onEdit: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AddTransactionScreen(editTx: t))),
                onDelete: () => tp.remove(t.id),
              )),
        ],
      ],
    );
  }
}
