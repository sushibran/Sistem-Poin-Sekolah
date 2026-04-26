import 'package:flutter/material.dart';
import '../models/point_model.dart';

class PointCard extends StatelessWidget {
  final PointModel point;
  const PointCard({super.key, required this.point});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: point.isPositif
              ? Colors.green.shade100
              : Colors.red.shade100,
          child: Icon(
            point.isPositif ? Icons.add_circle : Icons.remove_circle,
            color: point.isPositif ? Colors.green : Colors.red,
          ),
        ),
        title: Text(
          point.studentName,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Deskripsi pelanggaran/prestasi
            Text(
              point.type,
              style: const TextStyle(fontSize: 12),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              'Pasal ${point.chapter}  •  ${point.pointDate}  •  ${point.teacherName}',
              style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
            ),
          ],
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: point.isPositif ? Colors.green.shade50 : Colors.red.shade50,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: point.isPositif
                  ? Colors.green.shade300
                  : Colors.red.shade300,
            ),
          ),
          child: Text(
            '${point.score > 0 ? '+' : ''}${point.score.toStringAsFixed(0)}',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: point.isPositif
                  ? Colors.green.shade700
                  : Colors.red.shade700,
            ),
          ),
        ),
        isThreeLine: true,
      ),
    );
  }
}
