class PointModel {
  final int id;
  final int studentId;
  final int clauseId;
  final String pointDate;
  final int teacherId;
  final String studentName;
  final String chapter;
  final double score;
  final String type;
  final String teacherName;

  PointModel({
    required this.id,
    required this.studentId,
    required this.clauseId,
    required this.pointDate,
    required this.teacherId,
    required this.studentName,
    required this.chapter,
    required this.score,
    required this.type,
    required this.teacherName,
  });

  // Cek dari score, bukan dari field type
  bool get isPositif => score >= 0;

  factory PointModel.fromJson(Map<String, dynamic> json) {
    return PointModel(
      id: json['id'] ?? 0,
      studentId: json['student_id'] ?? 0,
      clauseId: json['clause_id'] ?? 0,
      pointDate: json['point_date']?.toString() ?? '',
      teacherId: json['teacher_id'] ?? 0,
      studentName: json['student_name']?.toString() ?? 'Unknown',
      chapter: json['chapter']?.toString() ?? '-',
      score: double.tryParse(json['score']?.toString() ?? '0') ?? 0.0,
      type: json['type']?.toString() ?? '-',
      teacherName: json['teacher_name']?.toString() ?? '-',
    );
  }
}
