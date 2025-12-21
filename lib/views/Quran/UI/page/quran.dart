import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:muslim_app/Core/Routing/routing.dart';
import 'package:muslim_app/Core/commonImports/commonImports.dart';
import 'package:muslim_app/Core/constants/colors.dart';
import 'package:muslim_app/Core/constants/decoration.dart';
import 'package:muslim_app/Core/constants/sizeClass.dart';
import 'package:muslim_app/data/repositories/dataRepo.dart';
import 'package:muslim_app/views/Quran/cubit/cubit/quran_cubit.dart';
import 'package:muslim_app/views/Surah/UI/page/JuzScreen.dart';
import 'package:muslim_app/views/Surah/UI/page/SurahScreen.dart';

class Quran extends StatefulWidget {
  const Quran({super.key});

  @override
  State<Quran> createState() => _QuranState();
}

class _QuranState extends State<Quran> {
  bool Juz = true;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => QuranCubit(),
      child: BlocConsumer<QuranCubit, QuranState>(
        listener: (context, state) {},
        builder: (context, state) {
          return SingleChildScrollView(
            child: Column(
              children: [
                Image.asset(
                  'assets/images/10604515.png',
                  width: screenWidth(context),
                  fit: BoxFit.cover,
                ),
                size.height(screenHight(context) / 30),
                Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: screenWidth(context) / 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                          onTap: () {
                            setState(() {
                              Juz = !Juz;
                            });
                          },
                          child: Column(
                            children: [
                              Text("Surah",
                                  style: GoogleFonts.poppins(
                                    fontSize: screenWidth(context) / 15,
                                    fontWeight: FontWeight.bold,
                                    color: !Juz
                                        ? AppColors.secondary
                                        : AppColors.textPrimary,
                                  )),
                              Container(
                                height: screenHight(context) / 200,
                                width: screenWidth(context) / 5,
                                color: !Juz
                                    ? AppColors.secondary
                                    : Colors.transparent,
                              ),
                            ],
                          )),
                      GestureDetector(
                          onTap: () {
                            setState(() {
                              Juz = !Juz;
                            });
                          },
                          child: Column(
                            children: [
                              Text("Juz",
                                  style: GoogleFonts.poppins(
                                    fontSize: screenWidth(context) / 15,
                                    fontWeight: FontWeight.bold,
                                    color: Juz
                                        ? AppColors.secondary
                                        : AppColors.textPrimary,
                                  )),
                              Container(
                                height: screenHight(context) / 200,
                                width: screenWidth(context) / 7,
                                color: Juz
                                    ? AppColors.secondary
                                    : Colors.transparent,
                              ),
                            ],
                          ))
                    ],
                  ),
                ),
                !Juz
                    ? state is QuranListLoading
                        ? const Center(
                            child: CircularProgressIndicator(),
                          )
                        : state is QuranSuccess
                            ? ListView.builder(
                                itemBuilder: (context, index) {
                                  return GestureDetector(
                                    onTap: () {
                                      getDataStore.UpdateLastRead(
                                          "Surah ${state.quranlist[index].name}");
                                      context.navigateTo(SurahScreen(
                                          surahNumber:
                                              state.quranlist[index].number));
                                    },
                                    child: SurahWidget(
                                      numberofSurah: state
                                          .quranlist[index].number
                                          .toString(),
                                      englishName:
                                          state.quranlist[index].englishName,
                                      name: state.quranlist[index].name,
                                    ),
                                  );
                                },
                                itemCount: state.quranlist.length,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics())
                            : Center(
                                child: Text(
                                  "Error loading Surahs",
                                  style: GoogleFonts.poppins(
                                    color:
                                        AppColors.whiteColor.withOpacity(0.7),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              )
                    : ListView.builder(
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () {
                              getDataStore.UpdateLastRead("Juz ${index + 1}");
                              context
                                  .navigateTo(Juzscreen(JuzNumber: index + 1));
                            },
                            child: SurahWidget(
                              numberofSurah: "${index + 1}",
                              englishName: "جزء ${index + 1}",
                              name: "Juz ${index + 1}",
                            ),
                          );
                        },
                        itemCount: 30,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics()),
              ],
            ),
          );
        },
      ),
    );
  }
}

class SurahWidget extends StatelessWidget {
  const SurahWidget({
    super.key,
    required this.numberofSurah,
    required this.englishName,
    required this.name,
  });
  final String numberofSurah;
  final String englishName;
  final String name;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: screenHight(context) / 8,
      margin: EdgeInsets.symmetric(
          horizontal: screenWidth(context) / 30,
          vertical: screenHight(context) / 80),
      decoration: DecorationMethod(),
      padding: EdgeInsets.symmetric(horizontal: screenWidth(context) / 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              CustomPaint(
                painter: _StarPainter(),
                child: SizedBox(
                  width: 42,
                  height: 42,
                  child: Center(
                    child: Text(
                      numberofSurah,
                      style: GoogleFonts.poppins(
                        color: AppColors.whiteColor.withOpacity(0.7),
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ),
              size.width(screenWidth(context) / 30),
              Text(
                englishName,
                style: GoogleFonts.poppins(
                  fontSize: englishName.length > 20
                      ? screenWidth(context) / 30
                      : englishName.length > 12
                          ? screenWidth(context) / 20
                          : screenWidth(context) / 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.whiteColor.withOpacity(0.7),
                ),
              ),
            ],
          ),
          Text(
            name,
            style: GoogleFonts.poppins(
              fontSize: name.length > 20
                  ? screenWidth(context) / 30
                  : name.length > 12
                      ? screenWidth(context) / 20
                      : screenWidth(context) / 18,
              fontWeight: FontWeight.bold,
              color: AppColors.whiteColor.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }
}

class _StarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.whiteColor.withOpacity(0.7)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeJoin = StrokeJoin.round;

    final path = Path();

    final center = Offset(size.width / 2, size.height / 2);
    final outerRadius = size.width / 2;
    final innerRadius = outerRadius * 0.75;

    const points = 8;
    final angleStep = pi / points;

    for (int i = 0; i < points * 2; i++) {
      final isOuter = i.isEven;
      final radius = isOuter ? outerRadius : innerRadius;
      final angle = i * angleStep - pi / 2;

      final x = center.dx + radius * cos(angle);
      final y = center.dy + radius * sin(angle);

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
