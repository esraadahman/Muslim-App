import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_icon_snackbar/flutter_icon_snackbar.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:muslim_app/Core/Hive/Hiveinit.dart';
import 'package:muslim_app/Core/Hive/hive_constants.dart';
import 'package:muslim_app/Core/Routing/routing.dart';
import 'package:muslim_app/Core/commonImports/commonImports.dart';
import 'package:muslim_app/Core/constants/colors.dart';
import 'package:muslim_app/Core/constants/decoration.dart';
import 'package:muslim_app/Core/constants/sizeClass.dart';
import 'package:muslim_app/views/Azkar/UI/page/AzkarScreen.dart';
import 'package:muslim_app/views/Tasbih/UI/Widget/Actions/AddTasbihDialog.dart';
import 'package:muslim_app/views/Tasbih/UI/Widget/Actions/DeleteTasbihDialog.dart';
import 'package:muslim_app/views/Tasbih/UI/Widget/Actions/EditTasbihDialog.dart';
import 'package:muslim_app/views/Tasbih/UI/Widget/TasbihCard.dart';
import 'package:muslim_app/views/Tasbih/UI/page/TasbihOnlyScreen.dart';
import 'package:muslim_app/views/Tasbih/cubit/cubit/tasbih_cubit.dart';

class TasbihScreen extends StatelessWidget {
  const TasbihScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TasbihCubit(),
      child: BlocConsumer<TasbihCubit, TasbihState>(
        listener: (context, state) {
          if (state is TasbihAddedSuccess) {
            IconSnackBar.show(
              context,
              snackBarType: SnackBarType.success,
              label: state.message,
              backgroundColor: AppColors.whiteColor,
              iconColor: AppColors.textPrimary,
              labelTextStyle: TextStyle(
                  fontSize: screenWidth(context) / 30,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary),
            );
          }
        },
        builder: (context, state) {
          return Scaffold(
            body: BackgroundCustom(
                child: SafeArea(
              child: state is TasbihLoadingList
                  ? Center(
                      child: CircularProgressIndicator(),
                    )
                  : state is TasbihSuccess
                      ? ListView.builder(
                          padding:
                              EdgeInsets.only(top: screenHight(context) * .01),
                          itemCount: state.tasbihList.entries.toList().length,
                          itemBuilder: (context, index) {
                            return GestureDetector(
                              onTap: () {
                                context.navigateTo(Tasbihonlyscreen(
                                  count: state.tasbihList.entries
                                      .toList()[index]
                                      .value,
                                  text: state.tasbihList.entries
                                      .toList()[index]
                                      .key,
                                ));
                              },
                              child: TasbihCard(
                                text: state.tasbihList.entries
                                    .toList()[index]
                                    .key,
                              ),
                            );
                          },
                        )
                      : Center(
                          child: Text(
                            "No Tasbihs found \nPlease add some.",
                            style: GoogleFonts.amiri(
                              fontSize: screenWidth(context) / 15,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
            )),
            floatingActionButton: FloatingActionButton(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              backgroundColor: AppColors.secondary,
              foregroundColor: AppColors.whiteColor,
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => AddTasbihDialog(
                    onAdd: (newTasbih) {
                      context.read<TasbihCubit>().AddToTasbihLsit(newTasbih);
                    },
                  ),
                );
              },
              child: const Icon(Icons.add),
            ),
          );
        },
      ),
    );
  }
}
