import 'package:clinik/model/patient_model.dart';

class QueueEntryModel {
  final int? id;
  final int? tokenNumber;
  final String? status;
  final String? queueDate;
  final int? appointmentId;
  final PatientModel? patient;
  final String? prescription; // new field
  final String? report;

  QueueEntryModel({
    this.id,
    this.tokenNumber,
    this.status,
    this.queueDate,
    this.appointmentId,
    this.patient,
    this.prescription,
    this.report
  });

  factory QueueEntryModel.fromJson(Map<String, dynamic> json) {
    return QueueEntryModel(
      id: json['id'],
      tokenNumber: json['tokenNumber'],
      status: json['status'],
      queueDate: json['queueDate'],
      appointmentId: json['appointmentId'],
      patient: json['appointment'] != null &&
          json['appointment']['patient'] != null
          ? PatientModel.fromJson(json['appointment']['patient'])
          : null,
      prescription: json['prescription'], // parse prescription
      report: json['report'],
    );
  }
}