import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/transaction_provider.dart';
import '../widgets/transaction_list.dart';
import 'add_transaction_screen.dart';
import '../utils/num_formatters.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tp = context.watch<TransactionProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manajemen Keuangan'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.all(12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      const Text('Total Pemasukan', style: TextStyle(fontSize: 12)),
                      const SizedBox(height: 6),
                      Text('Rp ${currencyFormatter.format(tp.totalIncome)}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green)),
                    ]),
                  ),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      const Text('Total Pengeluaran', style: TextStyle(fontSize: 12)),
                      const SizedBox(height: 6),
                      Text('Rp ${currencyFormatter.format(tp.totalExpense)}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.red)),
                    ]),
                  ),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                      const Text('Saldo', style: TextStyle(fontSize: 12)),
                      const SizedBox(height: 6),
                      Text('Rp ${currencyFormatter.format(tp.balance)}', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: tp.balance >= 0 ? Colors.blue.shade700 : Colors.red.shade700)),
                    ]),
                  ),
                ],
              ),
            ),
          ),
          const Expanded(child: TransactionList()),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AddTransactionScreen())),
        child: const Icon(Icons.add),
      ),
    );
  }
}
