import 'package:pixel_snap/cupertino.dart';
import '../../core/theme.dart';
import '../../core/constants.dart';
import '../../widgets/section_header.dart';

class MenuSection extends StatelessWidget {
  final String title;
  final List<MenuItemData> items;

  const MenuSection({
    super.key,
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          OverlineLabel(
            label: title,
            padding: const EdgeInsets.only(left: 4, bottom: 10),
          ),
          Container(
            decoration: kCardDecoration(),
            child: Column(
              children: items.asMap().entries.map((e) {
                final i = e.key;
                final item = e.value;
                return Column(
                  children: [
                    MenuRow(item: item),
                    if (i < items.length - 1)
                      Padding(
                        padding:
                        const EdgeInsets.symmetric(horizontal: 16),
                        child: Container(height: 0.5, color: kBorder),
                      ),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class MenuRow extends StatefulWidget {
  final MenuItemData item;
  final VoidCallback? onTap;

  const MenuRow({super.key, required this.item, this.onTap});

  @override
  State<MenuRow> createState() => _MenuRowState();
}

class _MenuRowState extends State<MenuRow>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 100));
    _scale = Tween(begin: 1.0, end: 0.97)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) {
        _ctrl.reverse();
        (widget.onTap ?? () {})();
      },
      onTapCancel: () => _ctrl.reverse(),
      child: ScaleTransition(
        scale: _scale,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
          child: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: item.color.withOpacity(0.13),
                  borderRadius: kBRxs,
                ),
                child: Icon(item.icon, color: item.color, size: 16),
              ),
              const SizedBox(width: 13),
              Expanded(child: Text(item.label, style: kTs(size: 14.5))),
              const Icon(CupertinoIcons.chevron_right,
                  color: kTextDim, size: 13),
            ],
          ),
        ),
      ),
    );
  }
}