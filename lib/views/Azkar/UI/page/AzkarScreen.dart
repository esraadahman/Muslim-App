import 'package:google_fonts/google_fonts.dart';
import 'package:muslim_app/Core/Routing/routing.dart';
import 'package:muslim_app/Core/commonImports/commonImports.dart';
import 'package:muslim_app/Core/constants/colors.dart';
import 'package:muslim_app/Core/constants/decoration.dart';
import 'package:muslim_app/Core/constants/sizeClass.dart';
import 'package:muslim_app/views/Azkar/UI/page/AzkarTypeScreen.dart';

class AzkarScreen extends StatelessWidget {
  const AzkarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BackgroundCustom(
        child: SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            size.height(screenHight(context) * .04),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    context.navigateTo(AzkarTypeScreen(isSabah: true));
                  },
                  child: AzkarMiniWidget(
                    imagePath: 'assets/images/contrast.png',
                    name: " اذكار الصباح   ",
                  ),
                ),
                GestureDetector(
                    onTap: () {
                      context.navigateTo(AzkarTypeScreen(isSabah: false));
                    },
                    child: AzkarMiniWidget(
                      imagePath: 'assets/images/crescent-moon.png',
                      name: " اذكار المساء   ",
                    ))
              ],
            )
          ],
        ),
      ),
    ));
  }
}

class AzkarMiniWidget extends StatelessWidget {
  const AzkarMiniWidget({
    super.key,
    required this.imagePath,
    required this.name,
  });
  final String imagePath;
  final String name;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: screenHight(context) / 6.5,
      width: screenWidth(context) / 2.7,
      decoration: DecorationMethod(),
      margin: EdgeInsets.symmetric(
          horizontal: screenWidth(context) / 20,
          vertical: screenHight(context) / 70),
      padding: EdgeInsets.symmetric(
          // horizontal: screenWidth(context) / 30,
          vertical: screenHight(context) / 50),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 100,
            height: 50,
            child: Image.asset(
              imagePath,
              fit: BoxFit.contain,
            ),
          ),
          Text(
            name,
            style: GoogleFonts.amiri(
              color: AppColors.whiteColor.withOpacity(0.7),
              fontSize: screenHight(context) / 40,
              fontWeight: FontWeight.bold,
            ),
          )
        ],
      ),
    );
  }
}

class BackgroundCustom extends StatelessWidget {
  const BackgroundCustom({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      Container(
        //   color: AppColors.background,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.background,
              AppColors.textPrimary.withOpacity(0.9),
            ],
          ),
        ),
      ),
      Positioned(
        bottom: 0,
        left: 0,
        right: 0,
        child: Opacity(
          opacity: 0.15,
          child: Image.asset(
            'assets/images/mosque 1 (1).png',
            fit: BoxFit.fill,
          ),
        ),
      ),
      child,
    ]);
  }
}
