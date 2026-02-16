import 'package:flutter/foundation.dart';

class TableSessionProvider extends ChangeNotifier {
  String? _tableCode; // e.g. "table_1"

  String? get tableCode => _tableCode;
  bool get hasTable => _tableCode != null && _tableCode!.isNotEmpty;

  void setTable(String tableCode) {
    _tableCode = tableCode;
    notifyListeners();
  }

  void clearTable() {
    _tableCode = null;
    notifyListeners();
  }
}
