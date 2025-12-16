import 'package:google_fonts/google_fonts.dart';
import 'package:muslim_app/Core/commonImports/commonImports.dart';
import 'package:muslim_app/Core/constants/colors.dart';
import 'package:muslim_app/Core/constants/sizeClass.dart';

class AyahKarasi extends StatelessWidget {
  const AyahKarasi({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(
            "آية الكرسي",
            style: GoogleFonts.amiri(),
          ),
          iconTheme: IconThemeData(
            size: screenWidth(context) / 15,
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              size.height(screenHight(context) / 30),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth(context) / 4.5,
                ),
                child: Text(
                  "بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيم",
                  style: GoogleFonts.amiri(
                      fontSize: 25,
                      color: AppColors.deepColor,
                      fontWeight: FontWeight.bold),
                ),
              ),
              size.height(screenHight(context) / 30),
              SizedBox(
                  height: screenHight(context),
                  child: ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: 1,
                      itemBuilder: (context, index) {
                        return RichText(
                          textDirection: TextDirection.rtl,
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text:
                                    "ٱللَّهُ لَاۤ إِلَـٰهَ إِلَّا هُوَ ٱلۡحَیُّ ٱلۡقَیُّومُۚ لَا تَأۡخُذُهُۥ سِنَةࣱ وَلَا نَوۡمࣱۚ لَّهُۥ مَا فِی ٱلسَّمَـٰوَ ٰ⁠تِ وَمَا فِی ٱلۡأَرۡضِۗ مَن ذَا ٱلَّذِی یَشۡفَعُ عِندَهُۥۤ إِلَّا بِإِذۡنِهِۦۚ یَعۡلَمُ مَا بَیۡنَ أَیۡدِیهِمۡ وَمَا خَلۡفَهُمۡۖ وَلَا یُحِیطُونَ بِشَیۡءࣲ مِّنۡ عِلۡمِهِۦۤ إِلَّا بِمَا شَاۤءَۚ وَسِعَ كُرۡسِیُّهُ ٱلسَّمَـٰوَ ٰ⁠تِ وَٱلۡأَرۡضَۖ وَلَا یَـُٔودُهُۥ حِفۡظُهُمَاۚ وَهُوَ ٱلۡعَلِیُّ ٱلۡعَظِیمُ",
                                style: GoogleFonts.amiri(
                                  fontSize: 22,
                                  height: 2,
                                  color: Colors.black,
                                ),
                              ),
                              TextSpan(
                                text: ' ﴿262﴾ ',
                                style: GoogleFonts.amiri(
                                  fontSize: 16,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        );
                      })),
            ],
          ),
        ));
  }
}
