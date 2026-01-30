class AttendanceModel {
  final String email;
  final DateTime? checkIn;
  final DateTime? checkOut;
  final DateTime date;

  AttendanceModel({
    required this.email,
    required this.date,
    this.checkIn,
    this.checkOut,
  });

  factory AttendanceModel.fromJson(Map<String, dynamic> json) {
    return AttendanceModel(
      email: json['email'],
      date: DateTime.parse(json['date']),
      checkIn: json['check_in'] != null
          ? DateTime.parse(json['check_in'])
          : null,
      checkOut: json['check_out'] != null
          ? DateTime.parse(json['check_out'])
          : null,
    );
  }
}
