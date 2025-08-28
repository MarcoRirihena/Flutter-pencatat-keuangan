import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/transaction.dart';
import '../providers/transaction_provider.dart';
import '../utils/num_formatters.dart';
import '../utils/category_data.dart';

class AddTransactionScreen extends StatefulWidget {
  final TransactionModel? editTx;
  const AddTransactionScreen({super.key, this.editTx});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _descCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();
  String _category = '';
  TransactionType _type = TransactionType.expense;
  DateTime _date = DateTime.now();

  @override
  void initState() {
    super.initState();
    final edit = widget.editTx;
    if (edit != null) {
      _descCtrl.text = edit.title;
      _amountCtrl.text = currencyFormatter.format(edit.amount);
      _category = edit.category;
      _type = edit.type;
      _date = edit.date;
    } else {
      // Default pilih kategori pertama dari expense
      _category = CategoryData.expenseCategories().first;
    }
  }

  @override
  void dispose() {
    _descCtrl.dispose();
    _amountCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final desc = _descCtrl.text.trim();
    final digits = _amountCtrl.text.replaceAll(RegExp(r'[^0-9]'), '');
    final amt = double.tryParse(digits) ?? 0;
    if (amt <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Masukkan nominal valid')));
      return;
    }

    final provider = Provider.of<TransactionProvider>(context, listen: false);
    if (widget.editTx != null) {
      final updated = TransactionModel(
        id: widget.editTx!.id,
        title: desc,
        amount: amt,
        category: _category,
        type: _type,
        date: _date,
      );
      await provider.update(updated);
    } else {
      final id = DateTime.now().toIso8601String();
      final newTx = TransactionModel(
        id: id,
        title: desc,
        amount: amt,
        category: _category,
        type: _type,
        date: _date,
      );
      await provider.add(newTx);
    }
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final cats = _type == TransactionType.income
        ? CategoryData.incomeCategories()
        : CategoryData.expenseCategories();

    return Scaffold(
      appBar: AppBar(title: Text(widget.editTx != null ? 'Edit Transaksi' : 'Tambah Transaksi')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(children: [
            // ✅ Deskripsi transaksi
            TextFormField(
              controller: _descCtrl,
              decoration: const InputDecoration(
                labelText: 'Deskripsi Transaksi',
                hintText: 'Contoh: Bayar Tagihan Listrik',
                border: OutlineInputBorder(),
              ),
              validator: (v) => (v == null || v.isEmpty) ? 'Wajib diisi' : null,
            ),
            const SizedBox(height: 16),

            // ✅ Nominal
            TextFormField(
              controller: _amountCtrl,
              decoration: const InputDecoration(
                labelText: 'Nominal (Rp)',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
              inputFormatters: [ThousandsFormatter()],
              validator: (v) => (v == null || v.isEmpty) ? 'Wajib diisi' : null,
            ),
            const SizedBox(height: 16),

            // ✅ Toggle Pemasukan / Pengeluaran
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ChoiceChip(
                  label: const Text('Pemasukan'),
                  selected: _type == TransactionType.income,
                  onSelected: (_) => setState(() {
                    _type = TransactionType.income;
                    _category = CategoryData.incomeCategories().first;
                  }),
                ),
                const SizedBox(width: 12),
                ChoiceChip(
                  label: const Text('Pengeluaran'),
                  selected: _type == TransactionType.expense,
                  onSelected: (_) => setState(() {
                    _type = TransactionType.expense;
                    _category = CategoryData.expenseCategories().first;
                  }),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // ✅ Dropdown kategori dinamis
            DropdownButtonFormField<String>(
              initialValue: _category,
              items: cats.map((c) {
                final cat = CategoryData.get(c);
                return DropdownMenuItem(
                  value: c,
                  child: Row(children: [
                    Icon(cat.icon, size: 18, color: cat.color),
                    const SizedBox(width: 8),
                    Text(c),
                  ]),
                );
              }).toList(),
              onChanged: (v) => setState(() => _category = v ?? cats.first),
              decoration: const InputDecoration(labelText: 'Kategori', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 16),

            // ✅ Tanggal
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.date_range),
              title: const Text('Tanggal'),
              subtitle: Text(_date.toLocal().toIso8601String().split('T').first),
              onTap: () async {
                final p = await showDatePicker(
                  context: context,
                  initialDate: _date,
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                );
                if (p != null) setState(() => _date = p);
              },
            ),
            const SizedBox(height: 20),

            // ✅ Tombol Simpan
            FilledButton.icon(
              onPressed: _save,
              icon: const Icon(Icons.save),
              label: const Text('Simpan'),
            ),
          ]),
        ),
      ),
    );
  }
}
