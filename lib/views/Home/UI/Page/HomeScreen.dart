import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:muslim_app/Core/Routing/routing.dart';
import 'package:muslim_app/Core/commonImports/commonImports.dart';
import 'package:muslim_app/Core/constants/colors.dart';
import 'package:muslim_app/Core/constants/decoration.dart';
import 'package:muslim_app/Core/constants/sizeClass.dart';
import 'package:muslim_app/data/repositories/dataRepo.dart';
import 'package:muslim_app/views/Home/cubit/cubit/home_cubit_cubit.dart';
import 'package:muslim_app/views/Surah/UI/page/SurahScreen.dart';
import 'package:muslim_app/views/Surah/UI/page/ayah_karasi.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubitCubit(),
      child: BlocConsumer<HomeCubitCubit, HomeCubitState>(
        listener: (context, state) {
          // TODO: implement listener
        },
        builder: (context, state) {
          if (state is LoadingHomeState) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          if (state is NextPrayerStateSucces) {
            return SingleChildScrollView(
              child: Column(
                children: [
                  size.height(screenHight(context) / 80),
                  Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: screenWidth(context) / 30),
                    child: Row(
                      children: [
                        SizedBox(
                            width: screenWidth(context) / 2.2,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'My Quran',
                                  style: GoogleFonts.poppins(
                                    fontSize: screenWidth(context) / 12,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                Text(
                                  'Bace Al-Quran Dengan Mudah',
                                  style: GoogleFonts.poppins(
                                    fontSize: screenWidth(context) / 28,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                Text(
                                  DateFormat('hh:mm a').format(state.now),
                                  style: TextStyle(
                                    fontSize: screenWidth(context) / 13,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                Text(
                                  state.today.toFormat("dd MMMM yyyy"),
                                  style: TextStyle(
                                    fontSize: screenWidth(context) / 28,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 6),
                              ],
                            )),
                        SizedBox(
                            width: screenWidth(context) / 2.2,
                            child: Image.asset('assets/images/image 4.png',
                                fit: BoxFit.fill)),
                      ],
                    ),
                  ),
                  size.height(screenHight(context) / 30),
                  Container(
                    height: screenHight(context) / 6,
                    width: screenWidth(context) / 1.1,
                    decoration: DecorationMethod(),
                    padding: EdgeInsets.symmetric(
                        horizontal: screenWidth(context) / 30,
                        vertical: screenHight(context) / 50),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Image.asset(
                          'assets/images/salah.png',
                          fit: BoxFit.fill,
                          height: screenHight(context) / 8,
                          color: AppColors.whiteColor.withOpacity(0.5),
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Next Prayer : ${state.nextPrayerName}",
                              style: TextStyle(
                                fontSize: screenWidth(context) / 20,
                                fontWeight: FontWeight.bold,
                                color: AppColors.whiteColor.withOpacity(0.8),
                              ),
                            ),
                            size.height(screenHight(context) / 80),
                            Text(
                              "Time Remaining : ${state.remaining!.inHours.remainder(24).toString().padLeft(2, '0')}:${state.remaining!.inMinutes.remainder(60).toString().padLeft(2, '0')}",
                              style: TextStyle(
                                fontSize: screenWidth(context) / 25,
                                fontWeight: FontWeight.bold,
                                color: AppColors.whiteColor.withOpacity(0.8),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  size.height(screenHight(context) / 30),
                  Container(
                    height: screenHight(context) / 6,
                    width: screenWidth(context) / 1.1,
                    decoration: DecorationMethod(),
                    padding: EdgeInsets.symmetric(
                        horizontal: screenWidth(context) / 30,
                        vertical: screenHight(context) / 50),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Image.asset(
                          'assets/images/quran.png',
                          fit: BoxFit.fill,
                          height: screenHight(context) / 8,
                          color: AppColors.whiteColor.withOpacity(0.5),
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Last Quran Reading",
                              style: TextStyle(
                                fontSize: screenWidth(context) / 20,
                                fontWeight: FontWeight.bold,
                                color: AppColors.whiteColor.withOpacity(0.8),
                              ),
                            ),
                            size.height(screenHight(context) / 80),
                            Text(
                              "${context.read<HomeCubitCubit>().text}",
                              style: TextStyle(
                                fontSize: screenWidth(context) / 25,
                                fontWeight: FontWeight.bold,
                                color: AppColors.whiteColor.withOpacity(0.8),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  size.height(screenHight(context) / 30),
                  Row(
                    children: [
                      size.width(screenWidth(context) / 25),
                      Text(
                        'Daily Quran Reading',
                        style: GoogleFonts.poppins(
                          fontSize: screenWidth(context) / 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                  size.height(screenHight(context) / 40),
                  Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: screenWidth(context) / 30),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            context.navigateTo(SurahScreen(surahNumber: 36));
                          },
                          child: DailyQuranWidget(
                            arabicText: "سورة يس",
                            englishText: "Surah Yaseen ",
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            context.navigateTo(AyahKarasi());
                          },
                          child: DailyQuranWidget(
                            arabicText: "ايه الكرسي",
                            englishText: "Ayat Al-Kursi ",
                          ),
                        )
                      ],
                    ),
                  ),
                  size.height(screenHight(context) / 40),
                  Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: screenWidth(context) / 30),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                            onTap: () {
                              context.navigateTo(SurahScreen(surahNumber: 1));
                            },
                            child: DailyQuranWidget(
                              arabicText: "سورة الفاتحة",
                              englishText: "Al-Fatiha",
                            )),
                        GestureDetector(
                          onTap: () {
                            context.navigateTo(SurahScreen(surahNumber: 19));
                          },
                          child: DailyQuranWidget(
                            arabicText: "سورة مريم",
                            englishText: "Ayat Al-Kursi ",
                          ),
                        )
                      ],
                    ),
                  ),
                  size.height(screenHight(context) / 40),
                ],
              ),
            );
          } else {
            return Center(
              child: Text(
                'Error: Unable to load data',
                style: const TextStyle(color: Colors.red),
              ),
            );
          }
        },
      ),
    );
  }
}

class DailyQuranWidget extends StatelessWidget {
  const DailyQuranWidget({
    super.key,
    required this.arabicText,
    required this.englishText,
  });
  final String arabicText;
  final String englishText;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: screenHight(context) / 7,
      width: screenWidth(context) / 2.3,
      decoration: DecorationMethod(),
      padding: EdgeInsets.symmetric(
          horizontal: screenWidth(context) / 30,
          vertical: screenHight(context) / 50),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            arabicText,
            //     textDirection: TextDirection.rtl,
            style: GoogleFonts.amiri(
              fontSize: screenWidth(context) / 15,
              fontWeight: FontWeight.bold,
              color: AppColors.whiteColor.withOpacity(0.8),
            ),
          ),
          size.height(screenHight(context) / 80),
          Text(
            englishText,
            style: TextStyle(
              fontSize: screenWidth(context) / 20,
              fontWeight: FontWeight.bold,
              color: AppColors.whiteColor.withOpacity(0.8),
            ),
          ),
        ],
      ),
    );
  }
}
