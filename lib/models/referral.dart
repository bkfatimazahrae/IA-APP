class Referral {
  final int? id;
  final int patientId;
  final String referringDoctor;
  final String referredTo;
  final String specialty;
  final String reason;
  final String urgency;
  final String status;
  final String? notes;
  final DateTime createdAt;

  Referral({
    this.id,
    required this.patientId,
    required this.referringDoctor,
    required this.referredTo,
    required this.specialty,
    required this.reason,
    required this.urgency,
    required this.status,
    this.notes,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'patient_id': patientId,
      'referring_doctor': referringDoctor,
      'referred_to': referredTo,
      'specialty': specialty,
      'reason': reason,
      'urgency': urgency,
      'status': status,
      'notes': notes,
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory Referral.fromMap(Map<String, dynamic> map) {
    return Referral(
      id: map['id'],
      patientId: map['patient_id'],
      referringDoctor: map['referring_doctor'],
      referredTo: map['referred_to'],
      specialty: map['specialty'],
      reason: map['reason'],
      urgency: map['urgency'],
      status: map['status'],
      notes: map['notes'],
      createdAt: DateTime.parse(map['created_at']),
    );
  }
}
