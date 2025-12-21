import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:muslim_app/Core/Notifications/FireBase/services/local_notification_service.dart';
import 'package:muslim_app/Core/commonImports/commonImports.dart';
import 'package:muslim_app/Core/constants/colors.dart';
import 'package:muslim_app/Core/constants/decoration.dart';
import 'package:muslim_app/Core/constants/sizeClass.dart';
import 'package:muslim_app/views/Azkar/cubit/cubit/azkar_cubit.dart';

class AzkarTypeScreen extends StatelessWidget {
  AzkarTypeScreen({super.key, required this.isSabah});
  bool isSabah;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AzkarCubit(isSabah),
      child: BlocConsumer<AzkarCubit, AzkarState>(
        listener: (context, state) {},
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              title: Text(
                isSabah ? "أذكار الصباح" : "أذكار المساء",
                style: GoogleFonts.amiri(
                    fontSize: screenWidth(context) / 15,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary),
              ),
              actions: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.access_time),
                      onPressed: () {
                        _showAzkarNotificationSheet(context, isSabah);
                      },
                    ),
                  ],
                ),
              ],
              centerTitle: true,
              iconTheme: IconThemeData(color: AppColors.deepColor),
            ),
            body: Container(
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
              child: SafeArea(
                child: Column(
                  children: [
                    state is AzkarLoading
                        ? Center(
                            child: CircularProgressIndicator(
                              color: AppColors.textPrimary,
                            ),
                          )
                        : state is AzkarSuccess
                            ? Expanded(
                                child: ListView.separated(
                                    itemBuilder: (context, index) {
                                      return Azkar_Zeker_Widget(
                                        bless: state.azkarModel[index].bless,
                                        count: state.azkarModel[index].repeat,
                                        zekr: state.azkarModel[index].zekr,
                                      );
                                    },
                                    separatorBuilder: (context, index) {
                                      return size
                                          .height(screenHight(context) * .02);
                                    },
                                    itemCount: state.azkarModel.length))
                            : Center(
                                child: Text("fail to load "),
                              )
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class Azkar_Zeker_Widget extends StatefulWidget {
  Azkar_Zeker_Widget({
    super.key,
    required this.zekr,
    required this.bless,
    this.count = 1,
  });
  final String zekr;
  final String bless;
  int count;

  @override
  State<Azkar_Zeker_Widget> createState() => _Azkar_Zeker_WidgetState();
}

class _Azkar_Zeker_WidgetState extends State<Azkar_Zeker_Widget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: screenWidth(context),
      decoration: DecorationMethod2(),
      margin: EdgeInsets.symmetric(
          horizontal: screenWidth(context) / 20,
          vertical: screenHight(context) / 70),
      padding: EdgeInsets.symmetric(
          horizontal: screenWidth(context) / 30,
          vertical: screenHight(context) / 50),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            textDirection: TextDirection.rtl,
            widget.zekr,
            style: GoogleFonts.amiri(
              color: AppColors.whiteColor.withOpacity(0.7),
              fontSize: screenHight(context) / 40,
              fontWeight: FontWeight.bold,
            ),
          ),
          size.height(screenHight(context) / 40),
          Text(
            widget.bless,
            textDirection: TextDirection.rtl,
            style: GoogleFonts.amiri(
              color: AppColors.whiteColor.withOpacity(0.7),
              fontSize: screenHight(context) / 60,
              fontWeight: FontWeight.bold,
            ),
          ),
          size.height(screenHight(context) / 40),
          Center(
            child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: widget.count == 0
                      ? AppColors.whiteColor.withOpacity(0.5)
                      : AppColors.secondary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 90, vertical: 15),
                  textStyle: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onPressed: () {
                  if (widget.count > 0) {
                    setState(() {
                      widget.count--;
                    });
                  }
                },
                child: Text("${widget.count}")),
          )
        ],
      ),
    );
  }
}

void _showAzkarNotificationSheet(BuildContext context, bool isSabah) {
  bool isEnabled = false;
  TimeOfDay selectedTime = const TimeOfDay(hour: 5, minute: 0);

  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
    ),
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                    "إعدادات الإشعارات",
                    style: GoogleFonts.amiri(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                /// 🔔 Enable Notifications
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "تفعيل الإشعارات",
                      style: GoogleFonts.amiri(fontSize: 18),
                    ),
                    Switch(
                      value: isEnabled,
                      onChanged: (value) {
                        setState(() => isEnabled = value);

                        if (!value) {
                          LocalNotificationService.cancelNotification(
                              isSabah ? 1 : 2);
                        }
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                /// ⏰ Time Picker
                ListTile(
                  enabled: isEnabled,
                  title: Text(
                    "وقت الإشعار",
                    style: GoogleFonts.amiri(fontSize: 18),
                  ),
                  subtitle: Text(
                    selectedTime.format(context),
                    style: GoogleFonts.amiri(),
                  ),
                  trailing: const Icon(Icons.schedule),
                  onTap: !isEnabled
                      ? null
                      : () async {
                          final picked = await showTimePicker(
                            context: context,
                            initialTime: selectedTime,
                          );

                          if (picked != null) {
                            setState(() => selectedTime = picked);

                            LocalNotificationService.showSchduledNotification(
                              id: isSabah ? 1 : 2,
                              time: picked,
                              title: isSabah ? "أذكار الصباح" : "أذكار المساء",
                              body: "لا تنسَ قراءة الأذكار 🤍",
                            );
                          }
                        },
                ),

                const SizedBox(height: 20),
              ],
            ),
          );
        },
      );
    },
  );
}
