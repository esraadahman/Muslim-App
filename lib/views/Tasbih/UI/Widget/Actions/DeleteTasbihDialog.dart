import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:muslim_app/Core/commonImports/commonImports.dart';
import 'package:muslim_app/Core/constants/colors.dart';
import 'package:muslim_app/Core/constants/sizeClass.dart';

class DeleteTasbihDialog extends StatelessWidget {
  final Function() onDelete;

  const DeleteTasbihDialog({super.key, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.whiteColor.withOpacity(.9),
      contentPadding: EdgeInsets.zero,
      title: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Center(
          child: Text(
            "Remove Tasbih",
            style: GoogleFonts.amiri(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
              fontSize: screenWidth(context) / 20,
            ),
          ),
        ),
      ),
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton(
              child: Text(
                "Cancel",
                style: GoogleFonts.amiri(
                  color: AppColors.lightRed,
                  fontSize: screenHight(context) / 60,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onPressed: () => Navigator.pop(context),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.secondary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                textStyle: GoogleFonts.amiri(
                  fontSize: screenHight(context) / 45,
                  fontWeight: FontWeight.bold,
                ),
              ),
              child: const Text("Confirm"),
              onPressed: () {
                onDelete();
                //  Navigator.pop(context);
              },
            ),
          ],
        ),
      ],
    );
  }
}
