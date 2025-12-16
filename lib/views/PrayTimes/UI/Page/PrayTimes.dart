import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muslim_app/Core/commonImports/commonImports.dart';
import 'package:muslim_app/Core/constants/Lists.dart';
import 'package:muslim_app/Core/constants/colors.dart';
import 'package:muslim_app/Core/constants/decoration.dart';
import 'package:muslim_app/Core/constants/sizeClass.dart';
import 'package:muslim_app/views/PrayTimes/cubit/cubit/pray_time_cubit.dart';

class Praytimes extends StatelessWidget {
  const Praytimes({super.key});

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
      // Positioned(
      //   bottom: 0,
      //   left: 0,
      //   right: 0,
      //   child: Opacity(
      //     opacity: 0.15,
      //     child: Image.asset(
      //       'assets/images/mosque 1 (1).png',
      //       fit: BoxFit.fill,
      //     ),
      //   ),
      // ),
      BlocProvider(
        create: (context) => PrayTimeCubit(),
        child: BlocConsumer<PrayTimeCubit, PrayTimeState>(
          listener: (context, state) {
            // TODO: implement listener
          },
          builder: (context, state) {
            return SafeArea(
              child: Column(
                children: [
                  SizedBox(
                    height: screenHight(context) / 4,
                    child: CustomPaint(
                      // size:
                      //     Size(screenWidth(context), screenHight(context) ),
                      painter: RPSCustomPainter(),
                      child: Center(
                        child: Text(
                          "Prayer Times",
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: screenHight(context) / 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Center(
                  //   child: Image.asset(
                  //     'assets/images/praying.png',
                  //     height: screenHight(context) / 6,
                  //     width: screenWidth(context) / 1.8,
                  //     color: AppColors.textPrimary,
                  //     fit: BoxFit.fill,
                  //   ),
                  // ),
                  // size.height(screenHight(context) * .01),
                  state is PrayTimeLoading
                      ? CircularProgressIndicator(
                          color: AppColors.textPrimary,
                        )
                      : state is PrayTimeSuccess
                          ? Expanded(
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: screenWidth(context) / 50),
                                child:

                                    // SizedBox(
                                    //   width: screenWidth(context),
                                    //   height: screenHight(context) / 1,
                                    // child:
                                    ListView.separated(
                                        itemBuilder: (context, index) {
                                          final prayer = state.prayers[index];
                                          // final prayer =
                                          //     cubit.cachedPrayers![index];
                                          return PrayTimeWidget(
                                            imagePath: images[index],
                                            prayerName: prayer.name,
                                            prayerTime: prayer.time,
                                          );
                                        },
                                        separatorBuilder: (context, index) {
                                          return size.height(
                                              screenHight(context) * .03);
                                        },
                                        itemCount: state.prayers.length),
                              ),
                            )
                          : Center(
                              child: Text(
                                'Error loading prayer times',
                                style: TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: screenHight(context) / 40,
                                ),
                              ),
                            ),
                ],
              ),
            );
          },
        ),
      ),
    ]);
  }
}

class PrayTimeWidget extends StatelessWidget {
  const PrayTimeWidget({
    super.key,
    required this.imagePath,
    required this.prayerName,
    required this.prayerTime,
  });
  final String imagePath;
  final String prayerName;
  final String prayerTime;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: screenHight(context) / 14,
      width: screenWidth(context) / 1.1,
      decoration:
          DecorationMethod().copyWith(borderRadius: BorderRadius.circular(50)),
      padding: EdgeInsets.symmetric(
          horizontal: screenWidth(context) / 30,
          vertical: screenHight(context) / 50),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.asset(
                imagePath,
                fit: BoxFit.fill,
                color: AppColors.whiteColor.withOpacity(0.7),
              ),
              size.width(screenWidth(context) / 30),
              Text(
                prayerName,
                style: TextStyle(
                  color: AppColors.whiteColor.withOpacity(0.7),
                  fontSize: screenHight(context) / 40,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Text(
            prayerTime,
            style: TextStyle(
              color: AppColors.whiteColor.withOpacity(0.7),
              fontSize: screenHight(context) / 40,
              fontWeight: FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}

class RPSCustomPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Path path_0 = Path();
    path_0.moveTo(size.width * 0.0001541758, size.height * 0.9992516);
    path_0.cubicTo(
        size.width * 0.01858052,
        size.height * 0.9483677,
        size.width * 0.02485091,
        size.height * 0.9213023,
        size.width * 0.03083233,
        size.height * 0.8749146);
    path_0.lineTo(size.width * 0.08321851, size.height * 0.8749146);
    path_0.cubicTo(
        size.width * 0.04515967,
        size.height * 0.5467107,
        size.width * 0.06322856,
        size.height * 0.3679717,
        size.width * 0.4292896,
        size.height * 0.09383029);
    path_0.cubicTo(
        size.width * 0.4575350,
        size.height * 0.06271656,
        size.width * 0.4734087,
        size.height * 0.04537177,
        size.width * 0.4962074,
        size.height * 0.0004300153);
    path_0.cubicTo(
        size.width * 0.5280696,
        size.height * 0.05005757,
        size.width * 0.5425870,
        size.height * 0.07145433,
        size.width * 0.5602548,
        size.height * 0.09383029);
    path_0.cubicTo(
        size.width * 0.9079548,
        size.height * 0.3164761,
        size.width * 0.9685361,
        size.height * 0.4966712,
        size.width * 0.9093757,
        size.height * 0.8869947);
    path_0.lineTo(size.width * 0.9676821, size.height * 0.8869947);
    path_0.cubicTo(
        size.width * 0.9737639,
        size.height * 0.9394932,
        size.width * 0.9805346,
        size.height * 0.9643547,
        size.width * 0.9996161,
        size.height * 0.9992516);

    Paint paint_0_stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    paint_0_stroke.color = AppColors.textPrimary;
    canvas.drawPath(path_0, paint_0_stroke);

    // Paint paint_0_fill = Paint()..style = PaintingStyle.fill;
    // paint_0_fill.color = Color(0xff000000).withOpacity(1.0);
    // canvas.drawPath(path_0, paint_0_fill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
