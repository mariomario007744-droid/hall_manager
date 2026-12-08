import 'package:material_ui/material_ui.dart';
import 'package:hall_manager/core/theme/theme_x.dart';

class PageDots extends StatelessWidget {
  const PageDots({super.key, required this.count, required this.index});

  final int count;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < count; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            margin: const EdgeInsetsDirectional.only(end: 6),
            width: i == index ? 22 : 6,
            height: 6,
            decoration: BoxDecoration(
              color: i == index
                  ? context.colors.primary
                  : context.extra.primaryBorder,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
      ],
    );
  }
}