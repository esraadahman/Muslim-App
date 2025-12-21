import 'package:muslim_app/Core/commonImports/commonImports.dart';
import 'package:muslim_app/Core/constants/colors.dart';

class CustomWidget extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Path path_0 = Path();
    path_0.moveTo(size.width * 0.4306076, size.height * 0.06005799);
    path_0.cubicTo(
        size.width * 0.4753964,
        size.height * 0.05405075,
        size.width * 0.4912998,
        size.height * 0.04121345,
        size.width * 0.5018350,
        size.height * 0.00004994885);
    path_0.cubicTo(
        size.width * 0.5045674,
        size.height * 0.04809907,
        size.width * 0.5166197,
        size.height * 0.06657108,
        size.width * 0.5871469,
        size.height * 0.06005799);
    path_0.cubicTo(
        size.width * 0.7471268,
        size.height * 0.05036045,
        size.width * 0.8655091,
        size.height * 0.02375224,
        size.width * 0.8621972,
        size.height * 0.1345646);
    path_0.cubicTo(
        size.width * 0.9609376,
        size.height * 0.1402819,
        size.width * 0.9667485,
        size.height * 0.2157620,
        size.width * 0.9396620,
        size.height * 0.4050020);
    path_0.cubicTo(
        size.width * 0.9387042,
        size.height * 0.4627306,
        size.width * 0.9366117,
        size.height * 0.4962545,
        size.width * 0.9996217,
        size.height * 0.5062908);
    path_0.cubicTo(
        size.width * 0.9429215,
        size.height * 0.5232098,
        size.width * 0.9281489,
        size.height * 0.5492872,
        size.width * 0.9396620,
        size.height * 0.6327507);
    path_0.cubicTo(
        size.width * 0.9634366,
        size.height * 0.8291422,
        size.width * 0.9351710,
        size.height * 0.8589448,
        size.width * 0.8621972,
        size.height * 0.8685542);
    path_0.cubicTo(
        size.width * 0.8553038,
        size.height * 0.9621506,
        size.width * 0.7586439,
        size.height * 0.9560048,
        size.width * 0.5776901,
        size.height * 0.9396375);
    path_0.cubicTo(
        size.width * 0.5285755,
        size.height * 0.9452356,
        size.width * 0.5038310,
        size.height * 0.9510189,
        size.width * 0.5002254,
        size.height * 0.9998470);
    path_0.cubicTo(
        size.width * 0.4888169,
        size.height * 0.9500564,
        size.width * 0.4700644,
        size.height * 0.9351027,
        size.width * 0.4068652,
        size.height * 0.9396375);
    path_0.cubicTo(
        size.width * 0.1936785,
        size.height * 0.9688039,
        size.width * 0.1323618,
        size.height * 0.9510511,
        size.width * 0.1287980,
        size.height * 0.8574789);
    path_0.cubicTo(
        size.width * 0.04258068,
        size.height * 0.8507290,
        size.width * 0.03232648,
        size.height * 0.7822271,
        size.width * 0.06078994,
        size.height * 0.5805961);
    path_0.cubicTo(
        size.width * 0.06782616,
        size.height * 0.5353403,
        size.width * 0.05308531,
        size.height * 0.5176440,
        size.width * 0.0006291670,
        size.height * 0.4968264);
    path_0.cubicTo(
        size.width * 0.04873239,
        size.height * 0.4833709,
        size.width * 0.05925915,
        size.height * 0.4608538,
        size.width * 0.06078994,
        size.height * 0.4050020);
    path_0.cubicTo(
        size.width * 0.04251911,
        size.height * 0.2303854,
        size.width * 0.03717235,
        size.height * 0.1391961,
        size.width * 0.1428825,
        size.height * 0.1345646);
    path_0.cubicTo(
        size.width * 0.1299163,
        size.height * 0.04261861,
        size.width * 0.2124592,
        size.height * 0.03610628,
        size.width * 0.4306076,
        size.height * 0.06005799);
    path_0.close();
    Paint paint_0_stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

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
    paint_0_fill.color = Color(0xff500F0F).withOpacity(1.0);
    canvas.drawPath(path_0, paint_0_fill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
