import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:muslim_app/Core/commonImports/commonImports.dart';
import 'package:muslim_app/Core/constants/colors.dart';
import 'package:muslim_app/Core/constants/sizeClass.dart';

class EditTasbihDialog extends StatefulWidget {
  final String initialText;
  final Function(String) onSave;

  const EditTasbihDialog({
    super.key,
    required this.initialText,
    required this.onSave,
  });

  @override
  State<EditTasbihDialog> createState() => _EditTasbihDialogState();
}

class _EditTasbihDialogState extends State<EditTasbihDialog> {
  late TextEditingController controller;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController(text: widget.initialText);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void save() {
    final text = controller.text.trim();
    if (text.isEmpty) return;

    widget.onSave(text);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
        backgroundColor: AppColors.whiteColor.withOpacity(.9),
        contentPadding: EdgeInsets.zero,
        title: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Center(
            child: Text(
              "Edit Tasbih",
              style: GoogleFonts.amiri(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
                fontSize: screenWidth(context) / 20,
              ),
            ),
          ),
        ),
        content: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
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
                child: const Text("Save"),
                onPressed: save,
              ),
            ],
          )
        ]
        // Container(
        //   decoration: BoxDecoration(
        //     gradient: LinearGradient(
        //       colors: [
        //         AppColors.secondary.withOpacity(0.9),
        //         AppColors.deepColor.withOpacity(0.9),
        //       ],
        //       begin: Alignment.topRight,
        //       end: Alignment.bottomLeft,
        //     ),
        //     borderRadius: BorderRadius.circular(20),
        //   ),
        //   padding: const EdgeInsets.all(16),
        //   child: Column(
        //     mainAxisSize: MainAxisSize.min,
        //     children: [
        //       const Text(
        //         "تعديل التسبيح",
        //         style: TextStyle(
        //           color: Colors.white,
        //           fontWeight: FontWeight.bold,
        //           fontSize: 18,
        //         ),
        //         textDirection: TextDirection.rtl,
        //       ),
        //       const SizedBox(height: 12),

        //       const SizedBox(height: 16),
        //       Row(
        //         mainAxisAlignment: MainAxisAlignment.end,
        //         children: [
        //           TextButton(
        //             child: const Text("إلغاء",
        //                 style: TextStyle(color: Colors.white)),
        //             onPressed: () => Navigator.pop(context),
        //           ),
        //           ElevatedButton(
        //             style: ElevatedButton.styleFrom(
        //               backgroundColor: Colors.white24,
        //             ),
        //             child: const Text("حفظ"),
        //             onPressed: save,
        //           ),
        //         ],
        //       ),
        //     ],
        //   ),
        // ),
        );
  }
}
