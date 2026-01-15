import 'package:gsheet_wrapper/data/gsheet/model/posting_model.dart';
import 'package:intl/intl.dart';

import '../../../core/gsheet-service/gsheet_base_repository.dart';

class PostingWorksheet extends GsheetBaseRepository<PostingModel> {
  PostingWorksheet(super.worksheet) : super(fromJson: PostingModel.fromJson);

  static List<String> get schema => PostingModel.schema;

  // Custom Query: findByUserId
  Future<List<PostingModel>> findByUserId(int userId) async {
    final all = await findAll();
    return all.where((post) => post.userId == userId).toList();
  }

  // Custom Query: findTodayPostings
  Future<List<PostingModel>> findTodayPostings() async {
    final todayDate = DateFormat('d MMM yyyy').format(DateTime.now());
    final all = await findAll();
    return all.where((post) => post.date == todayDate).toList();
  }

  // Overriding save to handle auto-metadata (like Spring @PrePersist)
  @override
  Future<bool> save(PostingModel entity) async {
    final now = DateTime.now();

    final preparedPosting = entity.copyWith(
      id: entity.id ?? await nextId(),
      day: DateFormat('EEEE').format(now),
      date: DateFormat('d MMM yyyy').format(now),
      createDate: entity.createDate ?? now.toString(),
      updateDate: now.toString(),
    );

    return super.save(preparedPosting);
  }
}
