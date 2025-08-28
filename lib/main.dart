import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'providers/transaction_provider.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final txProvider = TransactionProvider();
  await txProvider.load(); // pastikan data dimuat sebelum UI tampil
  runApp(MyApp(txProvider: txProvider));
}

class MyApp extends StatelessWidget {
  final TransactionProvider txProvider;
  const MyApp({super.key, required this.txProvider});

  @override
  Widget build(BuildContext context) {
    final base = ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue));
    return ChangeNotifierProvider.value(
      value: txProvider,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Keuangan App',
        theme: base.copyWith(textTheme: GoogleFonts.poppinsTextTheme(base.textTheme)),
        home: const HomeScreen(),
      ),
    );
  }
}
