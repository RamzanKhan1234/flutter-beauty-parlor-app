class AppointmentModel {
  final int id;
  final String date;
  final String slotTime;
  final String status;

  AppointmentModel({
    required this.id,
    required this.date,
    required this.slotTime,
    required this.status,
  });

  factory AppointmentModel.fromJson(Map<String, dynamic> json) {
    return AppointmentModel(
      id: json['id'],
      date: json['appointment_date'],
      slotTime: json['slot_time'],
      status: json['status'],
    );
  }
}
