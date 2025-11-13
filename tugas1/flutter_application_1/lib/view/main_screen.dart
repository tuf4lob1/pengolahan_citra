import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_1/core/constants/app_colors.dart';
import 'package:flutter_application_1/viewmodels/laporan_viewmodel.dart';
import 'package:flutter_application_1/view/widgets/laporan_card.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<LaporanViewModel>(context, listen: false).getAllLaporan());
  }

  @override
  Widget build(BuildContext context) {
    final laporanVM = Provider.of<LaporanViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lapor', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: AppColors.primaryDark,
        centerTitle: true,
      ),
      body: laporanVM.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: laporanVM.laporanList.length,
              itemBuilder: (context, index) {
                final laporan = laporanVM.laporanList[index];
                return LaporanCard(laporan: laporan);
              },
            ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: AppColors.primaryDark,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.notifications), label: 'Pengaduan'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}
