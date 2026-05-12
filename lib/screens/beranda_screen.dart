import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../db/database_helper.dart';
import '../utils/constants.dart';
import '../widgets/stat_card.dart';
import '../widgets/nav_button.dart';
import '../widgets/bar_chart_widget.dart';

class BerandaScreen extends StatefulWidget {
  const BerandaScreen({super.key});

  @override
  State<BerandaScreen> createState() => _BerandaScreenState();
}

class _BerandaScreenState extends State<BerandaScreen> {
  final _dbHelper = DatabaseHelper();
  int _doneCount = 0;
  int _undoneCount = 0;
  Map<String, int> _chartData = {};

  @override
  void initState() {
    super.initState();
    _loadStats();
  }

  Future<void> _loadStats() async {
    final done = await _dbHelper.getDoneCount();
    final undone = await _dbHelper.getUndoneCount();
    final chart = await _dbHelper.getTasksCompletedPerDay();
    if (mounted) {
      setState(() {
        _doneCount = done;
        _undoneCount = undone;
        _chartData = chart;
      });
    }
  }

  String _getFormattedDate() {
    final now = DateTime.now();
    final formatter = DateFormat('EEEE, dd MMMM yyyy', 'id_ID');
    return formatter.format(now);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'Beranda',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.primaryTeal,
        centerTitle: true,
        automaticallyImplyLeading: false,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Halo, User! 👋',
                          style: AppStyles.headingMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _getFormattedDate(),
                          style: AppStyles.subtitleText,
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.logout, color: AppColors.importantRed),
                    tooltip: 'Logout',
                    onPressed: () {
                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        '/login',
                        (route) => false,
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: StatCard(
                      label: 'Tugas Selesai',
                      count: _doneCount,
                      color: AppColors.normalGreen,
                      icon: Icons.check_circle,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: StatCard(
                      label: 'Belum Selesai',
                      count: _undoneCount,
                      color: AppColors.importantRed,
                      icon: Icons.pending_actions,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Card(
                color: AppColors.cardWhite,
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Grafik Tugas Selesai (7 Hari)',
                        style: AppStyles.headingMedium,
                      ),
                      const SizedBox(height: 12),
                      BarChartWidget(data: _chartData),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Menu',
                style: AppStyles.headingMedium,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: NavButton(
                      icon: Icons.add,
                      label: 'Tambah\nTugas Penting',
                      color: AppColors.importantRed,
                      onTap: () {
                        Navigator.pushNamed(context, '/tambah-penting')
                            .then((_) => _loadStats());
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: NavButton(
                      icon: Icons.add,
                      label: 'Tambah\nTugas Biasa',
                      color: AppColors.normalGreen,
                      onTap: () {
                        Navigator.pushNamed(context, '/tambah-biasa')
                            .then((_) => _loadStats());
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: NavButton(
                      icon: Icons.list_alt,
                      label: 'Daftar\nTugas',
                      color: Colors.blue,
                      onTap: () {
                        Navigator.pushNamed(context, '/daftar-tugas')
                            .then((_) => _loadStats());
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: NavButton(
                      icon: Icons.settings,
                      label: 'Pengaturan\n',
                      color: AppColors.textSecondary,
                      onTap: () {
                        Navigator.pushNamed(context, '/pengaturan');
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
