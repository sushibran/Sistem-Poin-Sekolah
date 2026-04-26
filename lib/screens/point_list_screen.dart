import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/point_provider.dart';
import '../widgets/point_card.dart';
import '../widgets/loading_error_widget.dart';
import 'rekap_screen.dart';

class PointListScreen extends StatefulWidget {
  const PointListScreen({super.key});

  @override
  State<PointListScreen> createState() => _PointListScreenState();
}

class _PointListScreenState extends State<PointListScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<PointProvider>().fetchAll());
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PointProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Poin Siswa'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        actions: [
          // Tombol navigasi ke halaman rekap
          IconButton(
            icon: const Icon(Icons.bar_chart),
            tooltip: 'Rekap Laporan',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const RekapScreen()),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
            child: TextField(
              onChanged: provider.search,
              decoration: InputDecoration(
                hintText: 'Cari nama siswa, pasal, guru...',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                prefixIcon: const Icon(Icons.search),
              ),
            ),
          ),
        ),
      ),
      body: switch (provider.state) {
        DataState.loading => const LoadingWidget(),
        DataState.error => AppErrorWidget(
          message: provider.errorMessage,
          onRetry: () => provider.fetchAll(),
        ),
        DataState.loaded =>
          provider.points.isEmpty
              ? const Center(child: Text('Tidak ada data poin'))
              : ListView.builder(
                  itemCount: provider.points.length,
                  itemBuilder: (_, i) => PointCard(point: provider.points[i]),
                ),
        _ => const SizedBox(),
      },
      // Tombol Add — read only, belum berfungsi
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Fitur tambah poin akan segera tersedia'),
              duration: Duration(seconds: 2),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
