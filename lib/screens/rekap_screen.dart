import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/point_provider.dart';
import '../widgets/loading_error_widget.dart';

class RekapScreen extends StatefulWidget {
  const RekapScreen({super.key});

  @override
  State<RekapScreen> createState() => _RekapScreenState();
}

class _RekapScreenState extends State<RekapScreen> {
  @override
  void initState() {
    super.initState();
    // Ambil data jika belum ada
    final provider = context.read<PointProvider>();
    if (provider.state != DataState.loaded) {
      Future.microtask(() => provider.fetchAll());
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PointProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Rekap Laporan Poin'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: switch (provider.state) {
        DataState.loading => const LoadingWidget(),
        DataState.error => AppErrorWidget(
          message: provider.errorMessage,
          onRetry: () => provider.fetchAll(),
        ),
        DataState.loaded => _buildRekap(provider),
        _ => const SizedBox(),
      },
    );
  }

  Widget _buildRekap(PointProvider provider) {
    final rekap = provider.rekapPerSiswa;

    if (rekap.isEmpty) {
      return const Center(child: Text('Tidak ada data rekap'));
    }

    // ── Summary card di atas ─────────────────────────────
    final totalPoin = provider.points.fold<double>(
      0,
      (sum, p) => sum + p.score,
    );
    final totalSiswa = rekap.length;
    final totalPelanggaran = provider.points.length;

    return Column(
      children: [
        // Summary Cards
        Container(
          color: Colors.orange.shade50,
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              _SummaryCard(
                label: 'Total Siswa',
                value: '$totalSiswa',
                icon: Icons.people,
                color: Colors.blue,
              ),
              _SummaryCard(
                label: 'Total Catatan',
                value: '$totalPelanggaran',
                icon: Icons.assignment,
                color: Colors.orange,
              ),
              _SummaryCard(
                label: 'Total Poin',
                value: totalPoin.toStringAsFixed(0),
                icon: Icons.score,
                color: totalPoin >= 0 ? Colors.green : Colors.red,
              ),
            ],
          ),
        ),

        // Header tabel
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          color: Colors.orange.shade100,
          child: const Row(
            children: [
              Expanded(
                flex: 3,
                child: Text(
                  'Nama Siswa',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Expanded(
                child: Text(
                  'Catatan',
                  style: TextStyle(fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ),
              Expanded(
                child: Text(
                  'Total Poin',
                  style: TextStyle(fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),

        // List rekap per siswa
        Expanded(
          child: ListView.separated(
            itemCount: rekap.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (_, i) {
              final item = rekap[i];
              final total = item['total_poin'] as double;
              final isNegative = total < 0;

              return ListTile(
                dense: true,
                leading: CircleAvatar(
                  radius: 16,
                  backgroundColor: isNegative
                      ? Colors.red.shade100
                      : Colors.green.shade100,
                  child: Text(
                    '${i + 1}',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: isNegative ? Colors.red : Colors.green,
                    ),
                  ),
                ),
                title: Text(
                  item['student_name'],
                  style: const TextStyle(fontSize: 13),
                ),
                subtitle: Text(
                  '${item['jumlah_pelanggaran']} pelanggaran  •  ${item['jumlah_prestasi']} prestasi',
                  style: const TextStyle(fontSize: 11),
                ),
                trailing: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: isNegative
                        ? Colors.red.shade50
                        : Colors.green.shade50,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isNegative
                          ? Colors.red.shade200
                          : Colors.green.shade200,
                    ),
                  ),
                  child: Text(
                    '${total > 0 ? '+' : ''}${total.toStringAsFixed(0)}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: isNegative ? Colors.red : Colors.green,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _SummaryCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(height: 4),
              Text(
                value,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: color,
                  fontSize: 16,
                ),
              ),
              Text(
                label,
                style: const TextStyle(fontSize: 10),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
