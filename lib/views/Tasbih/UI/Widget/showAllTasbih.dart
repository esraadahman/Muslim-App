import 'package:google_fonts/google_fonts.dart';
import 'package:muslim_app/Core/commonImports/commonImports.dart';
import 'package:muslim_app/Core/constants/colors.dart';
import 'package:muslim_app/Core/constants/decoration.dart';
import 'package:muslim_app/Core/constants/sizeClass.dart';
import 'package:muslim_app/data/repositories/dataRepo.dart';

void showAllTasbih(
  BuildContext context,
) {
  final _tasbihMap = getDataStore.getTasbihList();
  final total =
      _tasbihMap.values.fold<int>(0, (prev, element) => prev + element);
  showModalBottomSheet(
    backgroundColor: AppColors.background2,
    context: context,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
    ),
    isScrollControlled: true,
    builder: (context) {
      return Container(
        padding: EdgeInsets.all(16),
        height: MediaQuery.of(context).size.height * 0.5,
        child: Column(
          children: [
            Text(
              "All Tasbih",
              style: GoogleFonts.amiri(
                color: AppColors.textPrimary,
                fontSize: screenHight(context) / 35,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: _tasbihMap.length,
                itemBuilder: (context, index) {
                  String key = _tasbihMap.keys.elementAt(index);
                  int value = _tasbihMap[key]!;

                  return Container(
                    margin: EdgeInsets.symmetric(
                        vertical: 10), // space between tiles
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    decoration: DecorationMethod(),

                    child: ListTile(
                      title: Text(
                        key,
                        style: GoogleFonts.amiri(
                          color: AppColors.whiteColor,
                          fontSize: screenHight(context) / 35,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      trailing: Text(
                        value.toString(),
                        style: GoogleFonts.amiri(
                          color: AppColors.whiteColor,
                          fontSize: screenHight(context) / 35,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            size.height(20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Total Tasbih",
                  style: GoogleFonts.amiri(
                    color: AppColors.textPrimary,
                    fontSize: screenHight(context) / 35,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  total.toString(),
                  style: GoogleFonts.amiri(
                    color: AppColors.textPrimary,
                    fontSize: screenHight(context) / 35,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            )
          ],
        ),
      );
    },
  );
}
