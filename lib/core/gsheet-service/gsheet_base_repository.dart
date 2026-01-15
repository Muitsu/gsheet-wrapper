import 'package:gsheets/gsheets.dart';
import 'gsheet_entity.dart';

abstract class GsheetBaseRepository<T extends GsheetEntity> {
  final Worksheet _worksheet;
  final T Function(Map<String, String> json) fromJson;

  GsheetBaseRepository(this._worksheet, {required this.fromJson});

  // Find all rows
  Future<List<T>> findAll() async {
    final rows = await _worksheet.values.map.allRows();
    return rows?.map((row) => fromJson(row)).toList() ?? [];
  }

  // Find by ID (Primary Key)
  Future<T?> findById(int id) async {
    final row = await _worksheet.values.map.rowByKey(id, fromColumn: 1);
    return row == null ? null : fromJson(row);
  }

  // Save or Update (Spring-style "Save")
  Future<bool> save(T entity) async {
    if (entity.id == null) {
      return await _worksheet.values.map.appendRow(entity.toJson());
    }
    return await _worksheet.values.map.insertRowByKey(
      entity.id!,
      entity.toJson(),
    );
  }

  // Delete
  Future<bool> deleteById(int id) async {
    final index = await _worksheet.values.rowIndexOf(id);
    if (index == -1) return false;
    return await _worksheet.deleteRow(index);
  }

  // Helper to get next ID based on row count
  Future<int> nextId() async {
    final lastRow = await _worksheet.values.lastRow();
    if (lastRow == null) return 1;
    return (int.tryParse(lastRow.first) ?? 0) + 1;
  }
}
