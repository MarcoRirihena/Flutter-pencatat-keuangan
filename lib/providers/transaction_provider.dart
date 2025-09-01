import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import '../models/transaction.dart';

class TransactionProvider with ChangeNotifier {
  static const _boxName = 'transactions_box';
  Box<TransactionModel>? _box;

  bool get isReady => _box != null;

  Future<void> init() async {
    _box ??= await Hive.openBox<TransactionModel>(_boxName);
    notifyListeners();
  }

  List<TransactionModel> get all {
    final list = _box?.values.toList() ?? [];
    list.sort((a, b) => b.date.compareTo(a.date));
    return list;
  }

  // compatibility getter
  List<TransactionModel> get items => all;

  List<TransactionModel> get incomes =>
      all.where((e) => e.type == TransactionType.income).toList();

  List<TransactionModel> get expenses =>
      all.where((e) => e.type == TransactionType.expense).toList();

  double get totalIncome => incomes.fold(0.0, (p, e) => p + e.amount);

  double get totalExpense => expenses.fold(0.0, (p, e) => p + e.amount);

  double get balance => totalIncome - totalExpense;

  Future<void> add(TransactionModel tx) async {
    final box = _box!;
    await box.put(tx.id, tx);
    notifyListeners();
  }

  Future<void> update(TransactionModel tx) async {
    final box = _box!;
    if (box.containsKey(tx.id)) {
      await box.put(tx.id, tx);
      notifyListeners();
    }
  }

  Future<void> remove(String id) async {
    final box = _box!;
    if (box.containsKey(id)) {
      await box.delete(id);
      notifyListeners();
    }
  }

  Future<void> seedDemo() async {
    final box = _box!;
    if (box.isNotEmpty) return;
    final now = DateTime.now();
    await box.putAll({
      '1': TransactionModel(
        id: '1',
        title: 'Gaji Bulanan',
        amount: 5000000,
        category: 'Gaji',
        type: TransactionType.income,
        date: now.subtract(const Duration(days: 3)),
      ),
      '2': TransactionModel(
        id: '2',
        title: 'Makan Siang',
        amount: 35000,
        category: 'Makanan',
        type: TransactionType.expense,
        date: now.subtract(const Duration(days: 2)),
      ),
      '3': TransactionModel(
        id: '3',
        title: 'Transport',
        amount: 20000,
        category: 'Transport',
        type: TransactionType.expense,
        date: now.subtract(const Duration(days: 1)),
      ),
    });
    notifyListeners();
  }
}
