class Patient {
  final int? id;
  final String name;
  final int age;
  final String gender;
  final String phone;
  final String? email;
  final String bloodType;
  final String? address;
  final String? medicalHistory;
  final String? allergies;
  final DateTime createdAt;
  final DateTime updatedAt;

  Patient({
    this.id,
    required this.name,
    required this.age,
    required this.gender,
    required this.phone,
    this.email,
    required this.bloodType,
    this.address,
    this.medicalHistory,
    this.allergies,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'age': age,
      'gender': gender,
      'phone': phone,
      'email': email,
      'blood_type': bloodType,
      'address': address,
      'medical_history': medicalHistory,
      'allergies': allergies,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  factory Patient.fromMap(Map<String, dynamic> map) {
    return Patient(
      id: map['id'],
      name: map['name'],
      age: map['age'],
      gender: map['gender'],
      phone: map['phone'],
      email: map['email'],
      bloodType: map['blood_type'],
      address: map['address'],
      medicalHistory: map['medical_history'],
      allergies: map['allergies'],
      createdAt: DateTime.parse(map['created_at']),
      updatedAt: DateTime.parse(map['updated_at']),
    );
  }
}
