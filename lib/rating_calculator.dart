import 'supplier_rating.dart';

Map<String, SupplierRating> calculateRatings(
    List<Map<String, dynamic>> data) {

  final Map<String, SupplierRating> ratings = {};

  for (final row in data) {
    final supplier = row['supplier']?.toString().trim() ?? '';
    if (supplier.isEmpty) continue;


    ratings.putIfAbsent(
        supplier, () => SupplierRating(supplier));

    final s = ratings[supplier]!;

    final status = row['status']?.toString().trim();

    if (status == 'Received') {
      s.received++;
    } else if (status == 'Not Overdue') {
      s.notOverdue++;
    } else if (status == 'Overdue') {
      s.overdue++;
    }
  }

  return ratings;
}


// import 'package:mysupplierratingsystem/supplier_rating.dart';
//
// Map<String, SupplierRating> calculateRatings(
//     List<Map<String, dynamic>> data) {
//
//   final Map<String, SupplierRating> ratings = {};
//
//   for (final row in data) {
//     final supplier = row['supplier']?.toString().trim() ?? '';
//     if (supplier.isEmpty) continue;
//
//     ratings.putIfAbsent(supplier, () => SupplierRating(supplier));
//     final s = ratings[supplier]!;
//
//     final String overdueStatus =
//         row['status']?.toString().trim() ?? '';
//
//     // ==========================
//     // OVERDUE-ONLY SCORING
//     // ==========================
//     double score = 0;
//
//     if (overdueStatus == "Received") {
//       score = 60;
//     } else if (overdueStatus == "Not Overdue") {
//       score = 40;
//     } else if (overdueStatus == "Overdue") {
//       score = 20;
//     } else {
//       score = 10;
//     }
//
//     s.totalScore += score;
//     s.poCount++;
//   }
//
//   return ratings;
// }
//
//
