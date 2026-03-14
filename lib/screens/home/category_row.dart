import 'package:pixel_snap/cupertino.dart';
import '../../core/theme.dart';
import '../../core/constants.dart';
import '../../models/category_model.dart' as models; // <-- prefixed

class CategoryRow extends StatefulWidget {
  const CategoryRow({super.key});

  @override
  State<CategoryRow> createState() => _CategoryRowState();
}

class _CategoryRowState extends State<CategoryRow> {
  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 28, 24, 14),
          child: Text('Browse Category', style: kHeadingMD),
        ),
        SizedBox(
          height: kCategoryItemH,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            physics: const BouncingScrollPhysics(),
            itemCount: models.kCategories.length, // <-- prefixed
            itemBuilder: (_, i) {
              final c = models.kCategories[i]; // <-- prefixed
              final sel = i == _selected;
              return GestureDetector(
                onTap: () => setState(() => _selected = i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 240),
                  margin: const EdgeInsets.only(right: 12),
                  width: kCategoryItemW,
                  decoration: BoxDecoration(
                    color: sel ? c.color.withOpacity(0.16) : kCard,
                    borderRadius: kBRlg,
                    border: Border.all(
                      color: sel ? c.color.withOpacity(0.55) : kBorder,
                      width: sel ? 1.3 : 0.8,
                    ),
                    boxShadow: sel
                        ? [
                      BoxShadow(
                        color: c.color.withOpacity(0.20),
                        blurRadius: 12,
                      )
                    ]
                        : [],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        c.assetPath,
                        width: 28,
                        height: 28,
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) => Icon(
                          CupertinoIcons.star_fill,
                          color: c.color,
                          size: 24,
                        ),
                      ),
                      const SizedBox(height: 7),
                      Text(
                        c.name,
                        style: kTs(
                          size: 10.5,
                          color: sel ? c.color : kTextDim,
                          weight: sel ? FontWeight.w700 : FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}