import 'package:muslim_app/Core/commonImports/commonImports.dart';
import 'package:muslim_app/Core/constants/colors.dart';

class CardPiant extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Path path_0 = Path();
    path_0.moveTo(size.width * 0.0003581415, size.height * 0.4763573);
    path_0.lineTo(size.width * 0.1423333, size.height * 0.0008756567);
    path_0.lineTo(size.width * 0.8619856, size.height * 0.0008756567);
    path_0.lineTo(size.width * 0.9995885, size.height * 0.4763573);
    path_0.lineTo(size.width * 0.8619856, size.height * 0.9991243);
    path_0.lineTo(size.width * 0.1423333, size.height * 0.9991243);
    path_0.lineTo(size.width * 0.0003581415, size.height * 0.4763573);
    path_0.close();

    Paint paint_0_stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    paint_0_stroke.color = Colors.black.withOpacity(1.0);
    canvas.drawPath(path_0, paint_0_stroke);

    Paint paint_0_fill = Paint()
      ..style = PaintingStyle.fill
      ..shader = LinearGradient(
        begin: Alignment.topRight,
        end: Alignment.bottomLeft,
        colors: [
          AppColors.secondary.withOpacity(0.7),
          AppColors.deepColor.withOpacity(0.8),
        ],
      ).createShader(
        Rect.fromLTWH(0, 0, size.width, size.height),
      );
    ;
    paint_0_fill.color = Color(0xff441B1B).withOpacity(1.0);
    canvas.drawPath(path_0, paint_0_fill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
