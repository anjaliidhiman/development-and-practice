class TaskModel {
  final int id;
  final String title;
  final String discrp;

  TaskModel({required this.id, required this.title, required this.discrp});

  Map<String, dynamic> toJson() {
    return {'id': id, 'title': title, 'discrp': discrp};
  }

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'],
      title: json['title'],
      discrp: json['discrp'],
    );
  }
}
