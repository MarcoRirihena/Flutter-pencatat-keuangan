import 'package:flutter/material.dart';
import '../models/transaction.dart';
import '../utils/category_data.dart';
import '../utils/num_formatters.dart';

class TransactionItem extends StatelessWidget {
  final TransactionModel tx;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const TransactionItem({super.key, required this.tx, this.onEdit, this.onDelete});

  @override
  Widget build(BuildContext context) {
    final cat = CategoryData.get(tx.category);

    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: ListTile(
        leading: CircleAvatar(
          // ignore: deprecated_member_use
          backgroundColor: cat.color.withValues(alpha: 0.2),
          child: Icon(cat.icon, color: cat.color),
        ),
        title: Text(tx.title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('${tx.category} • ${tx.date.toLocal().toIso8601String().split('T').first}'),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '${tx.type == TransactionType.income ? '+' : '-'} ${currencyFormatter.format(tx.amount)}',
              style: TextStyle(
                color: tx.type == TransactionType.income ? Colors.green : Colors.red,
                fontWeight: FontWeight.bold,
              ),
            ),
            Row(mainAxisSize: MainAxisSize.min, children: [
              if (onEdit != null)
                IconButton(icon: const Icon(Icons.edit, size: 20), onPressed: onEdit),
              if (onDelete != null)
                IconButton(icon: const Icon(Icons.delete, size: 20), onPressed: onDelete),
            ]),
          ],
        ),
      ),
    );
  }
}
