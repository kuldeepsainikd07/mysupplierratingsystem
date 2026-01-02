import 'dart:convert';
import 'package:http/http.dart' as http;

class GoogleSheetService {
  static const String sheetId =
      "1C-lkL92TaCGpM4DxfOirot7pauefsD_rwiKSk6gzT-g";

  static Future<List<Map<String, String>>> fetchData() async {
    final url =
        "https://docs.google.com/spreadsheets/d/$sheetId/gviz/tq?tqx=out:json";

    final response = await http.get(Uri.parse(url));

    final jsonData = json.decode(
      response.body.substring(
        response.body.indexOf("{"),
        response.body.lastIndexOf("}") + 1,
      ),
    );

    final rows = jsonData['table']['rows'] as List;

    return rows.map<Map<String, String>>((row) {
      final cells = row['c'];

      return {
        "supplier": cells[1]?['v']?.toString() ?? "", // Column B
        "status": cells[5]?['v']?.toString() ?? "",   // Column F
      };
    }).toList();
  }
}


// import 'dart:convert';
// import 'package:http/http.dart' as http;
//
// class GoogleSheetService {
//   static const String sheetId =
//       "1C-lkL92TaCGpM4DxfOirot7pauefsD_rwiKSk6gzT-g";
//
//   static Future<List<Map<String, dynamic>>> fetchData() async {
//     final url =
//         "https://docs.google.com/spreadsheets/d/$sheetId/gviz/tq?tqx=out:json";
//
//     final response = await http.get(Uri.parse(url));
//
//     final jsonData = json.decode(
//       response.body.substring(
//         response.body.indexOf("{"),
//         response.body.lastIndexOf("}") + 1,
//       ),
//     );
//
//     final rows = jsonData['table']['rows'];
//
//     return rows.map<Map<String, dynamic>>((row) {
//       return {
//         "supplier": row['c'][1]?['v'] ?? '',
//         "helpDate": row['c'][3]?['v'] ?? '',
//         "deadlineDate": row['c'][4]?['v'] ?? '',
//         "resolvedDate": row['c'][5]?['v'] ?? '',
//         "status": row['c'][7]?['v'] ?? '',
//
//       };
//     }).toList();
//   }
// }
