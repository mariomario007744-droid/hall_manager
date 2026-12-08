import 'package:material_ui/material_ui.dart';

abstract class Styles {
  static const String _family = 'Inter';
  static const TextStyle fontSize12 = TextStyle(
    fontSize: 12,
    fontFamily: _family,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle fontSize10 = TextStyle(
    fontSize: 10,
    fontFamily: _family,
    fontWeight: FontWeight.w700,
  );
  static const TextStyle fontSize24 = TextStyle(
    fontSize: 24,
    fontFamily: _family,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle fontSize14 = TextStyle(
    fontSize: 14,
    fontFamily: _family,
    fontWeight: FontWeight.w400,
  );
}
