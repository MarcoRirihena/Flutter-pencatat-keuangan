import 'package:flutter/material.dart';

class Category {
  final String key;
  final IconData icon;
  final Color color;
  Category(this.key, this.icon, this.color);
}

class CategoryData {
  static final Map<String, Category> _map = {
    // ✅ Pemasukan
    'Gaji': Category('Gaji', Icons.payments, Colors.blue),
    'Bonus': Category('Bonus', Icons.card_giftcard, Colors.indigo),
    'Penjualan': Category('Penjualan', Icons.storefront, Colors.green),
    'Investasi': Category('Investasi', Icons.show_chart, Colors.teal),

    // ✅ Pengeluaran
    'Makanan': Category('Makanan', Icons.fastfood, Colors.orange),
    'Minuman': Category('Minuman', Icons.local_cafe, Colors.brown),
    'Transport': Category('Transport', Icons.directions_car, Colors.blueGrey),
    'Belanja': Category('Belanja', Icons.shopping_bag, Colors.purple),
    'Tagihan': Category('Tagihan', Icons.receipt_long, Colors.red),
    'Hiburan': Category('Hiburan', Icons.movie, Colors.pink),
    'Kesehatan': Category('Kesehatan', Icons.health_and_safety, Colors.redAccent),
    'Pendidikan': Category('Pendidikan', Icons.school, Colors.indigoAccent),
    'Rumah': Category('Rumah', Icons.home, Colors.brown),
    'Internet': Category('Internet', Icons.wifi, Colors.blue),
    'Lainnya': Category('Lainnya', Icons.category, Colors.grey),
  };

  static List<String> allCategories() => _map.keys.toList();

  static List<String> incomeCategories() =>
      ['Gaji', 'Bonus', 'Penjualan', 'Investasi'];

  static List<String> expenseCategories() => _map.keys
      .where((k) => !incomeCategories().contains(k))
      .toList();

  static Category get(String key) => _map[key] ?? _map['Lainnya']!;
}
