import 'package:pixel_snap/cupertino.dart';
import '../../core/theme.dart';
import '../../models/hotel_model.dart';
import '../../models/category_model.dart';
import '../../animations/fade_slide.dart';
import '../../widgets/hotel_card.dart';
import '../../widgets/section_header.dart';
import '../detail/hotel_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _ctrl = TextEditingController();
  final _focus = FocusNode();
  String _query = '';
  int _filterIdx = 0;

  final _filters = ['All', 'Hotels', 'Resorts', 'Villas', 'Unique'];

  List<HotelModel> get _results => searchHotels(_query);

  @override
  void dispose() {
    _ctrl.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: Container(
        decoration: const BoxDecoration(gradient: kBgGrad),
        child: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 18, 24, 18),
                child: FadeSlide(
                  child: Text('Explore', style: kTs(size: 30, weight: FontWeight.w900)),
                ),
              ),
              FadeSlide(
                delay: const Duration(milliseconds: 60),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: CupertinoTextField(
                    controller: _ctrl,
                    focusNode: _focus,
                    onChanged: (v) => setState(() => _query = v),
                    placeholder: 'Destinations, hotels, cities…',
                    placeholderStyle: kTs(color: kTextDim, size: 14.5),
                    style: kTs(size: 15),
                    cursorColor: kBlue,
                    prefix: const Padding(
                      padding: EdgeInsets.only(left: 14),
                      child: Icon(CupertinoIcons.search, color: kBlue, size: 17),
                    ),
                    suffix: _query.isNotEmpty
                        ? CupertinoButton(
                      padding: const EdgeInsets.only(right: 10),
                      minSize: 0,
                      onPressed: () {
                        _ctrl.clear();
                        setState(() => _query = '');
                      },
                      child: const Icon(
                        CupertinoIcons.clear_circled_solid,
                        color: kTextDim,
                        size: 17,
                      ),
                    )
                        : null,
                    decoration: BoxDecoration(
                      color: kCard,
                      borderRadius: kBRmd,
                      border: Border.all(color: kBorder, width: 0.8),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              FadeSlide(
                delay: const Duration(milliseconds: 100),
                child: SizedBox(
                  height: 38,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    itemCount: _filters.length,
                    itemBuilder: (_, i) {
                      final sel = i == _filterIdx;
                      return GestureDetector(
                        onTap: () => setState(() => _filterIdx = i),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.only(right: 9),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: sel ? kBlue : kCard,
                            borderRadius: BorderRadius.circular(19),
                            border: Border.all(
                              color: sel ? kBlue : kBorder,
                              width: 0.8,
                            ),
                          ),
                          child: Text(
                            _filters[i],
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
                ),
              ),
              const SizedBox(height: 14),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  '${_results.length} properties found',
                  style: kCaption,
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: _results.isEmpty
                    ? EmptyState(
                  assetPath: 'assets/images/illustrations/empty_search.png',
                  title: 'No results',
                  subtitle: 'Try searching for a city or hotel name',
                )
                    : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 110),
                  physics: const BouncingScrollPhysics(),
                  itemCount: _results.length,
                  itemBuilder: (ctx, i) => HotelSearchCard(
                    hotel: _results[i],
                    onTap: () => Navigator.of(ctx).push(
                      CupertinoPageRoute(
                        builder: (_) =>
                            HotelDetailScreen(hotel: _results[i]),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}