import 'package:flutter/material.dart';
import 'google_sheet_service.dart';
import 'supplier_rating.dart';
import 'supplier_detail_screen.dart';

class SupplierListScreen extends StatefulWidget {
  const SupplierListScreen({super.key});


  @override
  State<SupplierListScreen> createState() => _SupplierListScreenState();
}

class _SupplierListScreenState extends State<SupplierListScreen> {
  List<SupplierRating> suppliers = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final data = await GoogleSheetService.fetchData();
    final Map<String, SupplierRating> map = {};

    for (var row in data) {
      final name = row['supplier']!;
      final status = row['status']!;

      if (name.isEmpty) continue;

      map.putIfAbsent(name, () => SupplierRating(name));
      final s = map[name]!;

      if (status == "Received") {
        s.received++;
      } else if (status == "Not Overdue") {
        s.notOverdue++;
      } else if (status == "Overdue") {
        s.overdue++;
      }
    }

    setState(() {
      suppliers = map.values.toList();
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Supplier Rating")),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: suppliers.length,
        itemBuilder: (context, index) {
          final s = suppliers[index];

          return Card(
            child: ListTile(
              title: Text(s.name),
              subtitle: Row(
                children: List.generate(
                  s.stars,
                      (_) => const Icon(Icons.star,
                      color: Colors.amber, size: 18),
                ),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        SupplierDetailScreen(supplier: s),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}


// import 'package:flutter/material.dart';
// import 'google_sheet_service.dart';
// import 'supplier_rating.dart';
//
// class SupplierListScreen extends StatefulWidget {
//   const SupplierListScreen({super.key});
//
//   @override
//   State<SupplierListScreen> createState() => _SupplierListScreenState();
// }
//
// class _SupplierListScreenState extends State<SupplierListScreen> {
//   List<SupplierRating> suppliers = [];
//   bool loading = true;
//
//   @override
//   void initState() {
//     super.initState();
//     loadData();
//   }
//
//   Future<void> loadData() async {
//     final data = await GoogleSheetService.fetchData();
//
//     final Map<String, SupplierRating> map = {};
//
//     for (var row in data) {
//       final name = row['supplier']!;
//       final status = row['status']!;
//
//       if (name.isEmpty) continue;
//
//       map.putIfAbsent(name, () => SupplierRating(name));
//       final s = map[name]!;
//
//       if (status == "Received") {
//         s.received++;
//       } else if (status == "Not Overdue") {
//         s.notOverdue++;
//       } else if (status == "Overdue") {
//         s.overdue++;
//       }
//     }
//
//     setState(() {
//       suppliers = map.values.toList();
//       loading = false;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Supplier Rating")),
//       body: loading
//           ? const Center(child: CircularProgressIndicator())
//           : suppliers.isEmpty
//           ? const Center(child: Text("No Data Found"))
//           : ListView.builder(
//         itemCount: suppliers.length,
//         itemBuilder: (context, index) {
//           final s = suppliers[index];
//
//           return Card(
//             margin: const EdgeInsets.all(8),
//             child: ListTile(
//               title: Text(s.name),
//               subtitle: Row(
//                 children: List.generate(
//                   s.stars,
//                       (_) => const Icon(Icons.star,
//                       color: Colors.amber, size: 20),
//                 ),
//               ),
//               trailing: Text(
//                 s.averageScore.toStringAsFixed(1),
//                 style: const TextStyle(
//                     fontWeight: FontWeight.bold),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
//
//
// // import 'package:flutter/material.dart';
// // import 'package:mysupplierratingsystem/rating_calculator.dart';
// // import 'package:mysupplierratingsystem/star_rating.dart';
// // import 'package:mysupplierratingsystem/supplier_rating.dart';
// //
// // import 'google_sheet_service.dart';
// //
// //
// // class SupplierRatingScreen extends StatefulWidget {
// //   const SupplierRatingScreen({super.key});
// //
// //   @override
// //   State<SupplierRatingScreen> createState() =>
// //       _SupplierRatingScreenState();
// // }
// //
// // class _SupplierRatingScreenState extends State<SupplierRatingScreen> {
// //   late Future<Map<String, SupplierRating>> futureRatings;
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     futureRatings = loadData();
// //   }
// //
// //   Future<Map<String, SupplierRating>> loadData() async {
// //     final data = await GoogleSheetService.fetchData();
// //     return calculateRatings(data);
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: const Text("Supplier Star Rating")),
// //       body: FutureBuilder<Map<String, SupplierRating>>(
// //         future: futureRatings,
// //         builder: (context, snapshot) {
// //           if (snapshot.connectionState == ConnectionState.waiting) {
// //             return const Center(child: CircularProgressIndicator());
// //           }
// //
// //           if (!snapshot.hasData || snapshot.data!.isEmpty) {
// //             return const Center(child: Text("No data found"));
// //           }
// //
// //           final suppliers = snapshot.data!.values.toList();
// //
// //           return ListView.builder(
// //             itemCount: suppliers.length,
// //             itemBuilder: (context, index) {
// //               final s = suppliers[index];
// //
// //               return Card(
// //                 margin: const EdgeInsets.all(10),
// //                 elevation: 3,
// //                 child: ListTile(
// //                   title: Text(
// //                     s.supplier,
// //                     style: const TextStyle(
// //                         fontWeight: FontWeight.bold, fontSize: 16),
// //                   ),
// //                   subtitle: Column(
// //                     crossAxisAlignment: CrossAxisAlignment.start,
// //                     children: [
// //                       const SizedBox(height: 6),
// //                       // Text(
// //                       //   "Average PO Score: ${s.averageScore.toStringAsFixed(1)}",
// //                       // ),
// //                       const SizedBox(height: 6),
// //                       StarRating(rating: s.stars),
// //                     ],
// //                   ),
// //                   trailing: Text(
// //                     s.stars.toString() + " ★",
// //                     style: const TextStyle(
// //                         fontSize: 18, fontWeight: FontWeight.bold),
// //                   ),
// //                 ),
// //               );
// //             },
// //           );
// //         },
// //       ),
// //     );
// //   }
// // }
// //
// //
