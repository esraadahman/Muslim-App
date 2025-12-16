import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:muslim_app/Core/commonImports/commonImports.dart';
import 'package:muslim_app/Core/constants/colors.dart';
import 'package:muslim_app/Core/constants/sizeClass.dart';
import 'package:muslim_app/views/Surah/cubit/cubit/surah_cubit.dart';

class SurahScreen extends StatefulWidget {
  final int surahNumber;

  const SurahScreen({super.key, required this.surahNumber});

  @override
  State<SurahScreen> createState() => _SurahScreenState();
}

class _SurahScreenState extends State<SurahScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SurahCubit()..getSurah(widget.surahNumber),
      child: BlocConsumer<SurahCubit, SurahState>(
        listener: (context, state) {},
        builder: (context, state) {
          return state is SurahLoading
              ? Scaffold(
                  body: Center(child: CircularProgressIndicator()),
                )
              : state is SurahSuccess
                  ? Scaffold(
                      appBar: AppBar(
                        title: Text(
                          state.surahModel.name,
                          style: GoogleFonts.amiri(),
                        ),
                        iconTheme: IconThemeData(
                          size: screenWidth(context) / 15,
                        ),
                      ),
                      body: SingleChildScrollView(
                        child: Column(
                          children: [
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
                            SizedBox(
                                height: screenHight(context),
                                child: ListView.builder(
                                    padding: const EdgeInsets.all(16),
                                    itemCount: state.surahModel.numberOfAyahs,
                                    itemBuilder: (context, index) {
                                      final ayah =
                                          state.surahModel.ayahs[index];

                                      return RichText(
                                        textDirection: TextDirection.rtl,
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: ayah.text,
                                              style: GoogleFonts.amiri(
                                                fontSize: 22,
                                                height: 2,
                                                color: Colors.black,
                                              ),
                                            ),
                                            TextSpan(
                                              text: ' ﴿${ayah.numberInSurah}﴾ ',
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
                      ))
                  : Scaffold(
                      body: Center(
                        child: Text('Error loading Surah'),
                      ),
                    );
        },
      ),
    );
  }
}
