import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_icon_snackbar/flutter_icon_snackbar.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:muslim_app/Core/Routing/routing.dart';
import 'package:muslim_app/Core/commonImports/commonImports.dart';
import 'package:muslim_app/Core/constants/colors.dart';
import 'package:muslim_app/Core/constants/sizeClass.dart';
import 'package:muslim_app/data/repositories/dataRepo.dart';
import 'package:muslim_app/views/Azkar/UI/page/AzkarScreen.dart';
import 'package:muslim_app/views/SliderPart/UI/SliderWidget.dart';
import 'package:muslim_app/views/Tasbih/UI/Widget/Actions/DeleteTasbihDialog.dart';
import 'package:muslim_app/views/Tasbih/UI/Widget/Actions/EditTasbihDialog.dart';
import 'package:muslim_app/views/Tasbih/UI/Widget/CustomWidget.dart';
import 'package:muslim_app/views/Tasbih/UI/page/Tasbihs.dart';
import 'package:muslim_app/views/Tasbih/cubit/cubit/tasbih_cubit.dart';

class Tasbihonlyscreen extends StatefulWidget {
  Tasbihonlyscreen({
    super.key,
    required this.text,
    required this.count,
  });
  String text;
  int count;

  @override
  State<Tasbihonlyscreen> createState() => _TasbihonlyscreenState();
}

class _TasbihonlyscreenState extends State<Tasbihonlyscreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TasbihCubit(),
      child: BlocConsumer<TasbihCubit, TasbihState>(
        listener: (context, state) {
          if (state is TasbihResetSuccess) {
            // ScaffoldMessenger.of(context).showSnackBar(
            //   SnackBar(content: Text(state.message)),
            // );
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
            appBar: AppBar(
              title: Text(
                "Tasbih",
                style: GoogleFonts.poppins(
                    fontSize: screenWidth(context) / 15,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary),
              ),
              centerTitle: true,
              leading: IconButton(
                  onPressed: () async {
                    await context
                        .read<TasbihCubit>()
                        .ChangeCountOfTasbih(widget.text, widget.count);
                    context.navigateToAndClearStack(MainDrawerScreen(
                      index: 4,
                    ));
                  },
                  icon: Icon(Icons.arrow_back_ios_new)),
              actions: [
                IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (_) => EditTasbihDialog(
                          initialText: widget.text,
                          onSave: (newText) async {
                            await getDataStore.editTasbihName(
                                widget.text, newText);
                            setState(() {
                              widget.text = newText;
                            });
                          },
                        ),
                      );
                    }),
                IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (_) => DeleteTasbihDialog(
                        onDelete: () async {
                          //    await getDataStore.deleteTasbih(widget.text);
                          context.read<TasbihCubit>().RemoveTasbih(widget.text);
                          context.navigateToAndClearStack(MainDrawerScreen(
                            index: 4,
                          ));
                        },
                      ),
                    );
                  },
                ),
              ],
              elevation: 0,
            ),
            body: BackgroundCustom(
                child: SafeArea(
              child: Column(
                children: [
                  Container(
                    height: widget.text.length > 10
                        ? screenHight(context) / 2.5
                        : screenHight(context) / 3,
                    width: screenWidth(context),
                    margin: EdgeInsets.symmetric(
                        horizontal: screenWidth(context) / 20,
                        vertical: screenHight(context) / 70),
                    padding: EdgeInsets.symmetric(
                        // horizontal: screenWidth(context) / 30,
                        vertical: screenHight(context) / 50),
                    child: CustomPaint(
                      painter: CustomWidget(),
                      child: SizedBox(
                        height: screenHight(context) / 2,
                        width: screenWidth(context) * .5,
                        child: Center(
                          child: Text(
                            widget.text,
                            textAlign: TextAlign.center,
                            softWrap: true,
                            textDirection: TextDirection.rtl,
                            style: GoogleFonts.amiri(
                              color: AppColors.whiteColor.withOpacity(0.9),
                              fontSize: screenHight(context) / 35,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  size.height(screenHight(context) * .04),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      OverlappingCircles(
                        onIncrement: () {
                          setState(() {
                            widget.count++;
                          });
                        },
                        numberOfTasbih: widget.count,
                        onReset: () {
                          context
                              .read<TasbihCubit>()
                              .RestTasbihLsit(widget.text);
                          setState(() {
                            widget.count = 0;
                          });
                        },
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: screenWidth(context) / 15),
                        child: Image.asset(
                            "assets/images/bb1e9cb4-62cf-4c41-8e08-1809248934a3-removebg-preview.png",
                            width: screenWidth(context) / 5),
                      ),
                    ],
                  ),
                ],
              ),
            )),
          );
        },
      ),
    );
  }
}

class OverlappingCircles extends StatelessWidget {
  final VoidCallback onReset;
  int numberOfTasbih;
  final VoidCallback onIncrement;
  OverlappingCircles({
    Key? key,
    required this.onReset,
    required this.numberOfTasbih,
    required this.onIncrement,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      height: 200,
      child: Stack(
        alignment: Alignment.center,
        children: [
          GestureDetector(
            onTap: onIncrement,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.textPrimary, width: 6),
              ),
              alignment: Alignment.center,
              child: Text(
                numberOfTasbih.toString(),
                style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary),
              ),
            ),
          ),
          Positioned(
            right: 0,
            top: 40,
            child: GestureDetector(
              onTap: onReset,
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.textPrimary, width: 6),
                ),
                alignment: Alignment.center,
                child: const Text(
                  'Reset',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
