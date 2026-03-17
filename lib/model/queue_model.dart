class QueueModel{
  String date;

  QueueModel({
    required this.date,
  });

  Map<String , dynamic> toJson(){
    return {
      "date" : date
    };
  }
}