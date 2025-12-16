import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:muslim_app/Core/commonImports/commonImports.dart';
import 'package:muslim_app/Core/constants/colors.dart';
import 'package:muslim_app/Core/constants/sizeClass.dart';
import 'package:muslim_app/views/Surah/cubit/cubit/surah_cubit.dart';

class Juzscreen extends StatefulWidget {
  final int JuzNumber;

  const Juzscreen({super.key, required this.JuzNumber});

  @override
  State<Juzscreen> createState() => _JUZScreenState();
}

class _JUZScreenState extends State<Juzscreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SurahCubit()..getJUZ(widget.JuzNumber),
      child: BlocConsumer<SurahCubit, SurahState>(
        listener: (context, state) {},
        builder: (context, state) {
          return state is JuzLoading
              ? Scaffold(
                  body: Center(child: CircularProgressIndicator()),
                )
              : state is JuzSuccess
                  ? Scaffold(
                      appBar: AppBar(
                        title: Text(
                          state.juzmodel[0].juz.toString(),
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
                                    itemCount: state.juzmodel.length,
                                    itemBuilder: (context, index) {
                                      final ayah =
                                          state.juzmodel[index];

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
