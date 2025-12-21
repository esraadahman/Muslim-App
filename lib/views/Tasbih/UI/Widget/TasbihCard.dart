import 'package:google_fonts/google_fonts.dart';
import 'package:muslim_app/Core/commonImports/commonImports.dart';
import 'package:muslim_app/Core/constants/colors.dart';
import 'package:muslim_app/Core/constants/sizeClass.dart';
import 'package:muslim_app/views/Tasbih/UI/Widget/CardPaint.dart';

class TasbihCard extends StatelessWidget {
  final String text;

  const TasbihCard({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: screenHight(context) / 6.5,
      width: screenWidth(context),
      margin: EdgeInsets.symmetric(
        horizontal: screenWidth(context) / 40,
        //vertical: screenHight(context) / 70,
      ),
      padding: EdgeInsets.symmetric(
        vertical: screenHight(context) / 50,
      ),
      child: CustomPaint(
        painter: CardPiant(),
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: GoogleFonts.amiri(
              color: AppColors.whiteColor.withOpacity(0.9),
              fontSize: screenHight(context) / 35,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
