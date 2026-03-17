class PatientModel {
  final String? name;
  final String? phone;

  PatientModel({this.name, this.phone});

  factory PatientModel.fromJson(Map<String, dynamic> json) {
    return PatientModel(
      name: json['name'],
      phone: json['phone'],
    );
  }
}