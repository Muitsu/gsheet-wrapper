import 'package:gsheet_wrapper/core/gsheet-service/gsheet_constants.dart';

import '../data/gsheet/gsheet_database.dart';

class AppInitializer {
  static Future<void> init() async {
    await Future.wait([
      GsheetDatabase.init(
        GsheetConstants.credentials,
        GsheetConstants.spreadsheetId,
      ),
    ]);
  }
}
