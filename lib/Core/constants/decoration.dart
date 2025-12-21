import 'package:muslim_app/Core/commonImports/commonImports.dart';
import 'package:muslim_app/Core/constants/colors.dart';

BoxDecoration DecorationMethod() {
  return BoxDecoration(
    borderRadius: BorderRadius.circular(25),
    // color: AppColors.deepColor.withOpacity(0.2),
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        AppColors.secondary.withOpacity(0.7),
        AppColors.deepColor,
      ],
    ),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.3),
        blurRadius: 10,
        spreadRadius: 1,
        offset: const Offset(0, 3),
      ),
    ],
  );
}

BoxDecoration DecorationMethod2() {
  return BoxDecoration(
    borderRadius: BorderRadius.circular(25),
    // color: AppColors.deepColor.withOpacity(0.2),
    gradient: LinearGradient(
      begin: Alignment.topRight,
      end: Alignment.bottomLeft,
      colors: [
        AppColors.secondary.withOpacity(0.7),
        AppColors.deepColor.withOpacity(0.8),
      ],
    ),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.3),
        blurRadius: 10,
        spreadRadius: 1,
        offset: const Offset(0, 3),
      ),
    ],
  );
}

BoxDecoration DecorationMethodImage() {
  return BoxDecoration(
    borderRadius: BorderRadius.circular(25),
    // color: AppColors.deepColor.withOpacity(0.3),
    gradient: LinearGradient(
      begin: Alignment.topRight,
      end: Alignment.bottomLeft,
      colors: [
        AppColors.secondary.withOpacity(0.7),
        AppColors.deepColor.withOpacity(0.8),
      ],
    ),
    // image: DecorationImage(
    //   image: AssetImage('assets/images/Rectangle13.png'),
    //   fit: BoxFit.fill,
    // ),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.3),
        blurRadius: 10,
        spreadRadius: 1,
        offset: const Offset(0, 3),
      ),
    ],
  );
}
