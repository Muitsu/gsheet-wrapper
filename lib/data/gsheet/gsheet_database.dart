import 'package:gsheet_wrapper/data/gsheet/worksheet/posting_worksheet.dart';
import 'package:gsheets/gsheets.dart';

class GsheetDatabase {
  static late Spreadsheet _spreadsheet;

  // Repositories
  static late PostingWorksheet postings;
  // static late UserRepository users; // Easily add more!

  static Future<void> init(String credentials, String spreadsheetId) async {
    final gsheets = GSheets(credentials);
    _spreadsheet = await gsheets.spreadsheet(spreadsheetId);

    // Initialize specific sheets and pass them to repositories
    final postingSheet = await _getWorksheet(
      'Daily Scrum',
      PostingWorksheet.schema,
    );

    postings = PostingWorksheet(postingSheet);
  }

  static Future<Worksheet> _getWorksheet(
    String title,
    List<String> headers,
  ) async {
    var sheet = _spreadsheet.worksheetByTitle(title);
    if (sheet == null) {
      sheet = await _spreadsheet.addWorksheet(title);
      await sheet.values.insertRow(1, headers);
    }
    return sheet;
  }
}
