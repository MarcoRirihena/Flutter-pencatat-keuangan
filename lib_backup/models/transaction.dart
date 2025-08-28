// lib/models/transaction.dart
enum TransactionType { income, expense }

class TransactionModel {
  final String id;
  final String title;
  final double amount;
  final String category;
  final TransactionType type;
  final DateTime date;

  TransactionModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.type,
    required this.date,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'amount': amount,
        'category': category,
        'type': type.index,
        'date': date.toIso8601String(),
      };

  factory TransactionModel.fromMap(Map<String, dynamic> m) {
    final typeVal = m['type'];
    TransactionType parsedType;
    if (typeVal is int) {
      parsedType = TransactionType.values[typeVal.clamp(0, TransactionType.values.length - 1)];
    } else if (typeVal is String) {
      final intTry = int.tryParse(typeVal);
      if (intTry != null) {
        parsedType = TransactionType.values[intTry.clamp(0, TransactionType.values.length - 1)];
      } else {
        parsedType = typeVal.toLowerCase().contains('income') ? TransactionType.income : TransactionType.expense;
      }
    } else {
      parsedType = TransactionType.expense;
    }

    return TransactionModel(
      id: m['id'] as String,
      title: m['title'] as String,
      amount: (m['amount'] as num).toDouble(),
      category: m['category'] as String,
      type: parsedType,
      date: DateTime.parse(m['date'] as String),
    );
  }

  String toJson() => toMap().toString();
}
