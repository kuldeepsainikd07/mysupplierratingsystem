class SupplierRating {
  final String name;
  int received = 0;
  int notOverdue = 0;
  int overdue = 0;

  SupplierRating(this.name);

  int get total => received + notOverdue + overdue;

  double get averageScore {
    if (total == 0) return 0;

    return ((received * 60) +
        (notOverdue * 40) +
        (overdue * 20)) / total;
  }


  int get stars {
    if (averageScore >= 55) return 5;
    if (averageScore >= 40) return 4;
    if (averageScore >= 25) return 3;
    if (averageScore >= 20) return 2;
    return 1;
  }
}


// import 'package:flutter/foundation.dart';
//
// class SupplierRating {
//   final String supplier;
//
//   int received = 0;
//   int notOverdue = 0;
//   int overdue = 0;
//
//   SupplierRating(this.supplier);
//
//   int get total =>
//       received + notOverdue + overdue;
//
//   double get overduePercentage {
//     if (total == 0) return 0;
//     return (overdue / total) * 100;
//   }
//
//   int get stars {
//     final p = overduePercentage;
//
//     if (p >= 50) return 5;
//     if (p >= 30) return 4;
//     if (p >= 5) return 3;
//     if (p >= 2) return 2;
//     debugPrint('p: $p');
//     return 1;
//   }
// }
//
//
//
