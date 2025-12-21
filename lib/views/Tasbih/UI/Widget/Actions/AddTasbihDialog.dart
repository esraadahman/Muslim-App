import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:muslim_app/Core/commonImports/commonImports.dart';
import 'package:muslim_app/Core/constants/colors.dart';
import 'package:muslim_app/Core/constants/sizeClass.dart';

class AddTasbihDialog extends StatefulWidget {
  final Function(String) onAdd; // Callback to parent

  const AddTasbihDialog({super.key, required this.onAdd});

  @override
  State<AddTasbihDialog> createState() => _AddTasbihDialogState();
}

class _AddTasbihDialogState extends State<AddTasbihDialog> {
  final TextEditingController controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void addTasbih() {
    final text = controller.text.trim();
    if (text.isEmpty) return;

    widget.onAdd(text);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.whiteColor.withOpacity(0.9),
      title: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Center(
            child: Text(
          " ﴾ Add Tasbih ﴿ ",
          style: GoogleFonts.amiri(
            color: AppColors.textPrimary,
            fontSize: screenHight(context) / 35,
            fontWeight: FontWeight.bold,
          ),
        )),
      ),
      content: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: TextField(
          controller: controller,
          textDirection: TextDirection.rtl,
          style: GoogleFonts.amiri(
            color: AppColors.textPrimary,
            fontSize: screenHight(context) / 60,
            fontWeight: FontWeight.bold,
          ),
          decoration: InputDecoration(
            hintText: "Tasbih",
            hintStyle: GoogleFonts.amiri(
              color: AppColors.textPrimary,
              fontSize: screenHight(context) / 50,
              fontWeight: FontWeight.bold,
            ),
            border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(20))),
          ),
        ),
      ),
      actionsAlignment: MainAxisAlignment.spaceBetween,
      actions: [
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
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 5),
            textStyle: GoogleFonts.amiri(
              fontSize: screenHight(context) / 45,
              fontWeight: FontWeight.bold,
            ),
          ),
          child: const Text("Add"),
          onPressed: addTasbih,
        ),
      ],
    );
  }
}
