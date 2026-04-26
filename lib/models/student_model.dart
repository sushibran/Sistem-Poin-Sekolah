class StudentModel {
  final int id;
  final String nis;
  final String name;
  final String bday;
  final String bplace;
  final String gender;
  final int classId;
  final int majorId;

  StudentModel({
    required this.id,
    required this.nis,
    required this.name,
    required this.bday,
    required this.bplace,
    required this.gender,
    required this.classId,
    required this.majorId,
  });

  factory StudentModel.fromJson(Map<String, dynamic> json) {
    return StudentModel(
      id: json['id'],
      nis: json['nis'] ?? '',
      name: json['name'] ?? '',
      bday: json['bday'] ?? '',
      bplace: json['bplace'] ?? '',
      gender: json['gender'].toString(),
      classId: json['class_id'] ?? 0,
      majorId: json['major_id'] ?? 0,
    );
  }

  String get genderLabel => gender == '1' ? 'Laki-laki' : 'Perempuan';
}
