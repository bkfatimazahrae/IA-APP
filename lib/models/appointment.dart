class Appointment {
  final int? id;
  final int patientId;
  final String doctorName;
  final DateTime appointmentDate;
  final String appointmentTime;
  final String type;
  final String status;
  final String? notes;
  final DateTime createdAt;

  Appointment({
    this.id,
    required this.patientId,
    required this.doctorName,
    required this.appointmentDate,
    required this.appointmentTime,
    required this.type,
    required this.status,
    this.notes,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'patient_id': patientId,
      'doctor_name': doctorName,
      'appointment_date': appointmentDate.toIso8601String().split('T')[0],
      'appointment_time': appointmentTime,
      'type': type,
      'status': status,
      'notes': notes,
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory Appointment.fromMap(Map<String, dynamic> map) {
    return Appointment(
      id: map['id'],
      patientId: map['patient_id'],
      doctorName: map['doctor_name'],
      appointmentDate: DateTime.parse(map['appointment_date']),
      appointmentTime: map['appointment_time'],
      type: map['type'],
      status: map['status'],
      notes: map['notes'],
      createdAt: DateTime.parse(map['created_at']),
    );
  }
}
