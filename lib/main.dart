import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:bcrypt/bcrypt.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'utils/constants.dart';
import 'screens/login_screen.dart';
import 'screens/beranda_screen.dart';
import 'screens/tambah_penting_screen.dart';
import 'screens/tambah_biasa_screen.dart';
import 'screens/daftar_tugas_screen.dart';
import 'screens/pengaturan_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await _initDefaultCredentials();
  runApp(const AgendaNusantaraApp());
}

Future<void> _initDefaultCredentials() async {
  final prefs = await SharedPreferences.getInstance();
  if (prefs.getString('username') == null) {
    final hashedPassword = BCrypt.hashpw('user', BCrypt.gensalt());
    await prefs.setString('username', 'user');
    await prefs.setString('password_hash', hashedPassword);
  }
}

class AgendaNusantaraApp extends StatelessWidget {
  const AgendaNusantaraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStyles.appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryTeal),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('id', 'ID'),
        Locale('en', 'US'),
      ],
      locale: const Locale('id', 'ID'),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/beranda': (context) => const BerandaScreen(),
        '/tambah-penting': (context) => const TambahPentingScreen(),
        '/tambah-biasa': (context) => const TambahBiasaScreen(),
        '/daftar-tugas': (context) => const DaftarTugasScreen(),
        '/pengaturan': (context) => const PengaturanScreen(),
      },
    );
  }
}
