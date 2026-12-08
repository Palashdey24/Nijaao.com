import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nijaao_com/app/core/theme/app_colors.dart';
import 'package:nijaao_com/app/core/utils/responsive_helper.dart';
import 'package:nijaao_com/app/providers/search_provider.dart';
import 'package:nijaao_com/app/features/home/widgets/announcement_bar.dart';
import 'package:nijaao_com/app/features/home/widgets/header_navigation.dart';
import 'package:nijaao_com/app/features/home/widgets/footer_section.dart';
import 'package:nijaao_com/app/features/product/widgets/product_card.dart';

class SearchPage extends ConsumerStatefulWidget {
  const SearchPage({super.key});

  @override
  ConsumerState<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends ConsumerState<SearchPage> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final searchResultsAsync = ref.watch(searchResultsProvider);
    final query = ref.watch(searchQueryProvider);

    return Scaffold(
      drawer: const MobileNavigationDrawer(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const AnnouncementBar(),
            const HeaderNavigation(),

            Container(
              width: double.infinity,
              color: AppColors.primaryDarkGreen,
              padding: EdgeInsets.symmetric(
                horizontal: ResponsiveHelper.contentPadding(context),
                vertical: 40,
              ),
              child: Center(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 700),
                  child: Column(
                    children: [
                      const Text(
                        'Search Nijaao Store',
                        style: TextStyle(
                          fontFamily: 'Playfair Display',
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textWhite,
                        ),
                      ),
                      const SizedBox(height: 16),

                      TextField(
                        controller: _searchController,
                        autofocus: true,
                        style: const TextStyle(fontSize: 16, color: AppColors.textCharcoal),
                        decoration: InputDecoration(
                          hintText: 'Search for oils, spices, honey, or essentials...',
                          prefixIcon: const Icon(Icons.search, color: AppColors.primaryDarkGreen),
                          suffixIcon: _searchController.text.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.clear, color: AppColors.textMutedGreyGreen),
                                  onPressed: () {
                                    _searchController.clear();
                                    ref.read(searchQueryProvider.notifier).state = '';
                                  },
                                )
                              : null,
                          fillColor: AppColors.surfaceWhite,
                          filled: true,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        onChanged: (val) {
                          ref.read(searchQueryProvider.notifier).state = val;
                        },
                      ),
                      const SizedBox(height: 16),

                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        alignment: WrapAlignment.center,
                        children: [
                          const Text(
                            'Popular Searches: ',
                            style: TextStyle(color: AppColors.goldLight, fontSize: 12),
                          ),
                          _buildSearchTag('Mustard Oil'),
                          _buildSearchTag('Chilli Powder'),
                          _buildSearchTag('Sundarban Honey'),
                          _buildSearchTag('Ghee'),
                          _buildSearchTag('Turmeric'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

            Container(
              padding: EdgeInsets.symmetric(
                horizontal: ResponsiveHelper.contentPadding(context),
                vertical: 40,
              ),
              child: query.isEmpty
                  ? const Center(
                      child: Padding(
                        padding: EdgeInsets.all(48),
                        child: Text(
                          'Type a keyword above to search through our product catalog.',
                          style: TextStyle(fontSize: 16, color: AppColors.textMutedGreyGreen),
                        ),
                      ),
                    )
                  : searchResultsAsync.when(
                      data: (products) {
                        if (products.isEmpty) {
                          return Center(
                            child: Padding(
                              padding: const EdgeInsets.all(48),
                              child: Column(
                                children: [
                                  const Icon(
                                    Icons.search_off,
                                    size: 64,
                                    color: AppColors.textMutedGreyGreen,
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    'No products found matching "$query"',
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.primaryDarkGreen,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  const Text(
                                    'Try searching with different keywords like oil, spice, or honey.',
                                    style: TextStyle(color: AppColors.textMutedGreyGreen),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Search Results for "$query" (${products.length} items)',
                              style: const TextStyle(
                                fontFamily: 'Playfair Display',
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primaryDarkGreen,
                              ),
                            ),
                            const SizedBox(height: 24),
                            GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: ResponsiveHelper.gridCrossAxisCount(context),
                                crossAxisSpacing: 20,
                                mainAxisSpacing: 20,
                                childAspectRatio: 0.68,
                              ),
                              itemCount: products.length,
                              itemBuilder: (context, index) {
                                return ProductCard(product: products[index]);
                              },
                            ),
                          ],
                        );
                      },
                      loading: () => const Center(
                        child: Padding(
                          padding: EdgeInsets.all(48),
                          child: CircularProgressIndicator(color: AppColors.primaryDarkGreen),
                        ),
                      ),
                      error: (err, _) => Center(child: Text('Error: $err')),
                    ),
            ),

            const FooterSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchTag(String term) {
    return InkWell(
      onTap: () {
        _searchController.text = term;
        ref.read(searchQueryProvider.notifier).state = term;
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: AppColors.secondaryNaturalGreen.withOpacity(0.4),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          term,
          style: const TextStyle(
            color: AppColors.textWhite,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
