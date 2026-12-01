class AppConstants {
  // App Info
  static const String appName = 'MediConnect';
  static const String appVersion = '1.0.0';

  // Database
  static const String databaseName = 'medical_app.db';
  static const int databaseVersion = 1;

  // Appointment Types
  static const List<String> appointmentTypes = [
    'Checkup',
    'Follow-up',
    'Consultation',
    'Emergency',
    'Surgery',
    'Lab Test',
  ];

  // Appointment Status
  static const List<String> appointmentStatus = [
    'Scheduled',
    'Completed',
    'Cancelled',
    'Rescheduled',
  ];

  // Specialties
  static const List<String> specialties = [
    'Cardiology',
    'Dermatology',
    'Endocrinology',
    'Gastroenterology',
    'Neurology',
    'Oncology',
    'Orthopedics',
    'Pediatrics',
    'Pulmonology',
    'Urology',
  ];

  // Blood Types
  static const List<String> bloodTypes = [
    'A+',
    'A-',
    'B+',
    'B-',
    'AB+',
    'AB-',
    'O+',
    'O-',
  ];

  // Genders
  static const List<String> genders = [
    'Male',
    'Female',
    'Other',
  ];

  // Urgency Levels
  static const List<String> urgencyLevels = [
    'Low',
    'Normal',
    'High',
    'Urgent',
  ];

  // Risk Levels
  static const String riskLow = 'Low Risk';
  static const String riskModerate = 'Moderate Risk';
  static const String riskHigh = 'High Risk';
  static const String riskVeryHigh = 'Very High Risk';
  static const String riskCritical = 'Critical Risk';
}
