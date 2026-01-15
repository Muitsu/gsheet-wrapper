import '../../../core/gsheet-service/gsheet_entity.dart';

class PostingModel extends GsheetEntity {
  @override
  final int? id;
  final int userId;
  final String username;
  final String? day;
  final String? date;
  final String todayPlans;
  final String blocker;
  final String? createDate;
  final String? updateDate;

  PostingModel({
    this.id,
    required this.userId,
    required this.username,
    this.day,
    this.date,
    required this.todayPlans,
    required this.blocker,
    this.createDate,
    this.updateDate,
  });

  // Spring-style: Helper to create a new instance with updated metadata
  PostingModel copyWith({
    int? id,
    String? day,
    String? date,
    String? createDate,
    String? updateDate,
  }) {
    return PostingModel(
      id: id ?? this.id,
      userId: userId,
      username: username,
      day: day ?? this.day,
      date: date ?? this.date,
      todayPlans: todayPlans,
      blocker: blocker,
      createDate: createDate ?? this.createDate,
      updateDate: updateDate ?? this.updateDate,
    );
  }

  factory PostingModel.fromJson(Map<String, dynamic> json) {
    return PostingModel(
      id: int.tryParse(json['id'].toString()),
      userId: int.parse(json['user_id'].toString()),
      username: json['username'],
      day: json['day'],
      date: json['date'],
      todayPlans: json['today_plans'],
      blocker: json['blocker'],
      createDate: json['createDate'],
      updateDate: json['updateDate'],
    );
  }

  @override
  Map<String, dynamic> toJson() => {
    'id': id,
    'user_id': userId,
    'username': username,
    'day': day,
    'date': date,
    'today_plans': todayPlans,
    'blocker': blocker,
    'createDate': createDate,
    'updateDate': updateDate,
  };

  static const List<String> schema = [
    'id',
    'user_id',
    'username',
    'day',
    'date',
    'today_plans',
    'blocker',
    'createDate',
    'updateDate',
  ];
}
