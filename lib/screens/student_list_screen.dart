import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/student_provider.dart';
import '../widgets/student_card.dart';
import '../widgets/loading_error_widget.dart';

class StudentListScreen extends StatefulWidget {
  const StudentListScreen({super.key});

  @override
  State<StudentListScreen> createState() => _StudentListScreenState();
}

class _StudentListScreenState extends State<StudentListScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<StudentProvider>().fetchAll());
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<StudentProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Siswa'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
            child: TextField(
              onChanged: provider.search,
              decoration: InputDecoration(
                hintText: 'Cari nama / NIS...',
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
          provider.students.isEmpty
              ? const Center(child: Text('Tidak ada data siswa'))
              : ListView.builder(
                  itemCount: provider.students.length,
                  itemBuilder: (_, i) =>
                      StudentCard(student: provider.students[i]),
                ),
        _ => const SizedBox(),
      },
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          /* Tambah siswa — opsional */
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
