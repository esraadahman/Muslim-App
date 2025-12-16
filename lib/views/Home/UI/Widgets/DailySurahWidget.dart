// import 'package:google_fonts/google_fonts.dart';
// import 'package:muslim_app/Core/commonImports/commonImports.dart';
// import 'package:muslim_app/Core/constants/colors.dart';
// import 'package:muslim_app/Core/constants/sizeClass.dart';

// class Dailysurahwidget extends StatefulWidget {
//   final int surahNumber;

//   const Dailysurahwidget({super.key, required this.surahNumber});

//   @override
//   State<Dailysurahwidget> createState() => _SurahScreenState();
// }

// class _SurahScreenState extends State<Dailysurahwidget> {
//   late Future<Map<String, dynamic>> surahFuture;

//   @override
//   void initState() {
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         appBar: AppBar(
//           title: Text(
//             "سورة يس",
//             style: GoogleFonts.amiri(),
//           ),
//           iconTheme: IconThemeData(
//             size: screenWidth(context) / 15,
//           ),
//         ),
//         body: SingleChildScrollView(
//           child: Column(
//             children: [
//               Padding(
//                 padding: EdgeInsets.symmetric(
//                   horizontal: screenWidth(context) / 4.5,
//                 ),
//                 child: Text(
//                   "بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيم",
//                   style: TextStyle(
//                       fontSize: 25,
//                       color: AppColors.deepColor,
//                       fontWeight: FontWeight.bold),
//                 ),
//               ),
//               SizedBox(
//                   height: screenHight(context),
//                   child: ListView.builder(
//                       padding: const EdgeInsets.all(16),
//                       itemCount: 10,
//                       itemBuilder: (context, index) {
//                         final ayah = 20;

//                         return Padding(
//                             padding: const EdgeInsets.only(bottom: 16),
//                             child: RichText(
//                               textDirection: TextDirection.rtl,
//                               text: TextSpan(
//                                 children: [
//                                   TextSpan(
//                                     text: "ayah",
//                                     style: GoogleFonts.amiri(
//                                       fontSize: 22,
//                                       height: 2,
//                                       color: Colors.black,
//                                     ),
//                                   ),
//                                   TextSpan(
//                                     text: ' ﴿20﴾ ',
//                                     style: GoogleFonts.amiri(
//                                       fontSize: 16,
//                                       color: Colors.grey,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ));
//                       })),
//             ],
//           ),
//         ));
//   }
// }
