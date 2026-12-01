class MedicalRecord {
  final int? id;
  final int patientId;
  final String diagnosis;
  final String? prescription;
  final String? labResults;
  final String? notes;
  final double? riskScore;
  final DateTime createdAt;

  MedicalRecord({
    this.id,
    required this.patientId,
    required this.diagnosis,
    this.prescription,
    this.labResults,
    this.notes,
    this.riskScore,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'patient_id': patientId,
      'diagnosis': diagnosis,
      'prescription': prescription,
      'lab_results': labResults,
      'notes': notes,
      'risk_score': riskScore,
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory MedicalRecord.fromMap(Map<String, dynamic> map) {
    return MedicalRecord(
      id: map['id'],
      patientId: map['patient_id'],
      diagnosis: map['diagnosis'],
      prescription: map['prescription'],
      labResults: map['lab_results'],
      notes: map['notes'],
      riskScore: map['risk_score']?.toDouble(),
      createdAt: DateTime.parse(map['created_at']),
    );
  }
}
