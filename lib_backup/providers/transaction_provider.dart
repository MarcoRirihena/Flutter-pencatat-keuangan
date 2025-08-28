// lib/providers/transaction_provider.dart
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/transaction.dart';

class TransactionProvider with ChangeNotifier {
  static const _key = 'keuangan_transactions_v1';
  final List<TransactionModel> _items = [];

  List<TransactionModel> get items {
    final copy = [..._items];
    copy.sort((a, b) => b.date.compareTo(a.date));
    return copy;
  }

  List<TransactionModel> get incomes => items.where((t) => t.type == TransactionType.income).toList();
  List<TransactionModel> get expenses => items.where((t) => t.type == TransactionType.expense).toList();

  double get totalIncome => incomes.fold(0.0, (p, e) => p + e.amount);
  double get totalExpense => expenses.fold(0.0, (p, e) => p + e.amount);
  double get balance => totalIncome - totalExpense;

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_key);
      if (raw != null && raw.isNotEmpty) {
        final decoded = jsonDecode(raw) as List<dynamic>;
        _items.clear();
        for (final e in decoded) {
          if (e is Map) {
            _items.add(TransactionModel.fromMap(Map<String, dynamic>.from(e)));
          } else {
            // ignore malformed
          }
        }
        notifyListeners();
      }
    } catch (e) {
      // ignore parse issues
      _items.clear();
      notifyListeners();
    }
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    final enc = jsonEncode(_items.map((e) => e.toMap()).toList());
    await prefs.setString(_key, enc);
  }

  Future<void> add(TransactionModel tx) async {
    _items.add(tx);
    await _save();
    notifyListeners();
  }

  Future<void> update(TransactionModel tx) async {
    final idx = _items.indexWhere((e) => e.id == tx.id);
    if (idx != -1) {
      _items[idx] = tx;
      await _save();
      notifyListeners();
    }
  }

  Future<void> remove(String id) async {
    _items.removeWhere((e) => e.id == id);
    await _save();
    notifyListeners();
  }

  // demo
  Future<void> seedDemo() async {
    if (_items.isNotEmpty) return;
    final now = DateTime.now();
    _items.addAll([
      TransactionModel(id: now.subtract(const Duration(days: 3)).toIso8601String(), title: 'Gaji', amount: 5000000, category: 'Gaji', type: TransactionType.income, date: now.subtract(const Duration(days: 3))),
      TransactionModel(id: now.subtract(const Duration(days: 2)).toIso8601String(), title: 'Makan Siang', amount: 35000, category: 'Makanan', type: TransactionType.expense, date: now.subtract(const Duration(days: 2))),
    ]);
    await _save();
    notifyListeners();
  }
}
