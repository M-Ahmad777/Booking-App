import 'package:pixel_snap/cupertino.dart';
import '../../core/theme.dart';
import '../../models/category_model.dart';

class FilterChips extends StatefulWidget {
  final ValueChanged<int> onChanged;

  const FilterChips({super.key, required this.onChanged});

  @override
  State<FilterChips> createState() => _FilterChipsState();
}

class _FilterChipsState extends State<FilterChips> {
  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 38,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        itemCount: kSearchFilters.length,
        itemBuilder: (_, i) {
          final f = kSearchFilters[i];
          final sel = i == _selected;
          final color = f.activeColor ?? kBlue;
          return GestureDetector(
            onTap: () {
              setState(() => _selected = i);
              widget.onChanged(i);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(right: 9),
              padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: sel ? color : kCard,
                borderRadius: BorderRadius.circular(19),
                border: Border.all(
                  color: sel ? color : kBorder,
                  width: 0.8,
                ),
              ),
              child: Text(
                f.label,
                style: kTs(
                  size: 12.5,
                  color: sel ? kText : kTextMid,
                  weight: sel ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}