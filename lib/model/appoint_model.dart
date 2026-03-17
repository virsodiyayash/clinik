import 'package:clinik/model/query_entry_model.dart';

class AppointmentModel {
  final int? id;
  final String appointmentDate;
  final String timeSlot;
  final String? status;
  final QueueEntryModel? queueEntry;

  AppointmentModel({
    this.id,
    required this.appointmentDate,
    required this.timeSlot,
    this.status,
    this.queueEntry,
  });

  factory AppointmentModel.fromJson(Map<String, dynamic> json) {
    return AppointmentModel(
      id: json['id'],
      appointmentDate: json['appointmentDate'],
      timeSlot: json['timeSlot'],
      status: json['status'],
      queueEntry: json['queueEntry'] != null
          ? QueueEntryModel.fromJson(json['queueEntry'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "appointmentDate": appointmentDate,
      "timeSlot": timeSlot,
    };
  }
}