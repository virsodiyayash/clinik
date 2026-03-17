class DoctorQueue {
  int id;
  int tokenNumber;
  String status;
  String patientName;
  int patientId;
  int appointmentId;

  DoctorQueue({
    required this.id,
    required this.tokenNumber,
    required this.status,
    required this.patientName,
    required this.patientId,
    required this.appointmentId,
  });

  factory DoctorQueue.fromJson(Map<String, dynamic> json) {
    return DoctorQueue(
      id: json['id'],
      tokenNumber: json['tokenNumber'],
      status: json['status'],
      patientName: json['patientName'],
      patientId: json['patientId'],
      appointmentId: json['appointmentId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'tokenNumber': tokenNumber,
      'status': status,
      'patientName': patientName,
      'patientId': patientId,
      'appointmentId': appointmentId,
    };
  }
}