import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:muslim_app/Core/constants/Lists.dart';
import 'package:muslim_app/Core/constants/colors.dart';
import 'package:muslim_app/Core/constants/sizeClass.dart';
import 'package:muslim_app/data/repositories/dataRepo.dart';
import 'package:muslim_app/views/Azkar/UI/page/AzkarScreen.dart';
import 'package:muslim_app/views/Home/UI/Page/HomeScreen.dart';
import 'package:muslim_app/views/PrayTimes/UI/Page/PrayTimes.dart';
import 'package:muslim_app/views/Quran/UI/page/quran.dart';
import 'package:muslim_app/views/Tasbih/UI/Widget/Actions/AddTasbihDialog.dart';
import 'package:muslim_app/views/Tasbih/UI/Widget/showAllTasbih.dart';
import 'package:muslim_app/views/Tasbih/UI/page/Tasbihs.dart';

class MainDrawerScreen extends StatefulWidget {
  int index;
  MainDrawerScreen({super.key, this.index = 0});

  @override
  State<MainDrawerScreen> createState() => _MainDrawerScreenState();
}

class _MainDrawerScreenState extends State<MainDrawerScreen> {
  late int currentIndex;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    currentIndex = widget.index;
  }

  final List<Widget> pages = const [
    HomeScreen(),
    Quran(),
    AzkarScreen(),
    Praytimes(),
    TasbihScreen()
  ];

  final List<String> titles = [
    'Home',
    'Quran',
    'Azkar',
    'Pray Time',
    'Tasbih',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          titles[currentIndex],
          style: GoogleFonts.poppins(
              fontSize: screenWidth(context) / 15,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary),
        ),
        centerTitle: true,
        iconTheme: IconThemeData(color: AppColors.deepColor),
        actions: [
          if (currentIndex == 4)
            IconButton(
                onPressed: () {
          
                  showAllTasbih(context);
                },
                icon: Icon(
                  Icons.menu_open_rounded,
                  size: screenWidth(context) / 14,
                ))
        ],
      ),
      drawer: Drawer(
        width: screenWidth(context) / 1.5,
        backgroundColor: AppColors.background,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
          topRight: Radius.circular(50),
          bottomRight: Radius.circular(50),
        )),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: screenHight(context) / 4,
                  decoration: BoxDecoration(
                    color: AppColors.deepColor,
                    borderRadius: BorderRadius.only(
                      bottomRight: Radius.circular(200),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.5),
                        blurRadius: 10,
                        spreadRadius: 1,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                ),
                // Positioned(
                //   left: screenWidth(context) / 6,
                //   top: screenHight(context) / 10,
                //   child: Center(
                //     child: Text(
                //       'Muslim',
                //       style: TextStyle(
                //         fontSize: screenWidth(context) / 16,
                //         color: Colors.white,
                //         fontWeight: FontWeight.bold,
                //       ),
                //     ),
                //   ),
                // ),
                Positioned(
                  child: CircleAvatar(
                    radius: screenWidth(context) / 7,
                    backgroundImage:
                        const AssetImage('assets/images/person.png'),
                  ),
                  top: screenHight(context) / 13,
                  left: screenWidth(context) / 7,
                ),
              ],
            ),
            size.height(screenHight(context) / 20),
            for (int i = 0; i < titles.length; i++)
              Container(
                margin: EdgeInsets.symmetric(
                    horizontal: screenWidth(context) / 29, vertical: 8),
                decoration: BoxDecoration(
                  color: currentIndex == i
                      ? AppColors.deepColor.withOpacity(0.2)
                      : AppColors.deepColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: ListTile(
                  leading: _getIcon(i, currentIndex == i),
                  title: Text(
                    titles[i],
                    style: TextStyle(
                      fontSize: screenWidth(context) / 23,
                      fontWeight: FontWeight.bold,
                      color: currentIndex == i
                          ? AppColors.deepColor
                          : AppColors.whiteColor.withOpacity(0.7),
                    ),
                  ),
                  selected: currentIndex == i,
                  onTap: () {
                    setState(() {
                      currentIndex = i;
                    });
                    Navigator.pop(context);
                  },
                ),
              )
          ],
        ),
      ),
      body: pages[currentIndex],
    );
  }

  Widget _getIcon(int index, bool isSelected) {
    return SizedBox(
      width: 32, // FIXED WIDTH (important)
      height: 32,
      child: Image.asset(
        _getIconPath(index),
        width: 24,
        height: 24,
        color: isSelected
            ? AppColors.deepColor
            : AppColors.whiteColor.withOpacity(0.7),
      ),
    );
  }

  String _getIconPath(int index) {
    switch (index) {
      case 0:
        return 'assets/images/mosque.png';
      case 1:
        return 'assets/images/quran.png';
      case 2:
        return 'assets/images/prayer (1).png';
      case 3:
        return 'assets/images/prayer-rug.png';
      case 4:
        return 'assets/images/prayer.png';
      default:
        return 'assets/images/prayer.png';
    }
  }
}
