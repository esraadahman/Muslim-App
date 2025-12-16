import 'package:google_fonts/google_fonts.dart';
import 'package:muslim_app/Core/Routing/routing.dart';
import 'package:muslim_app/Core/commonImports/commonImports.dart';
import 'package:muslim_app/Core/constants/colors.dart';
import 'package:muslim_app/Core/constants/sizeClass.dart';
import 'package:muslim_app/Core/utils/widgets/infoWidget.dart';
import 'package:muslim_app/views/SliderPart/UI/SliderWidget.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Infowidget(
        builder: (context, deviceInfo) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Quran App',
                style: GoogleFonts.poppins(
                  fontSize: deviceInfo.localWidth / 10,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              size.height(15),
              Text(
                'Learn Quran everyday and\nrecite once a day',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: deviceInfo.localWidth / 25,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              size.height(20),
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    margin: EdgeInsets.symmetric(
                        horizontal: deviceInfo.localWidth / 12,
                        vertical: deviceInfo.localHeight / 30),
                    width: deviceInfo.localWidth / 1.2,
                    height: deviceInfo.localWidth / 1,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                          image: AssetImage('assets/images/mosque 1.png')),
                      color: AppColors.deepColor,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.5),
                          blurRadius: 10,
                          //    spreadRadius: 1,
                          offset: const Offset(2, 3),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                      bottom: -7,
                      right: deviceInfo.localWidth / 3,
                      child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.secondary,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 30, vertical: 15),
                            textStyle: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          onPressed: () {
                            context.navigateToAndClearStack(MainDrawerScreen());
                          },
                          child: Text('Get Started')))
                ],
              )
            ],
          );
        },
      ),
    );
  }
}
