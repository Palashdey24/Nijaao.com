import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:nijaao_com/app/core/constants/app_constants.dart';
import 'package:nijaao_com/app/core/constants/asset_constants.dart';
import 'package:nijaao_com/app/core/theme/app_colors.dart';
import 'package:nijaao_com/app/core/utils/responsive_helper.dart';
import 'package:url_launcher/url_launcher.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveHelper.isDesktop(context);

    return Container(
      color: AppColors.primaryDarkGreen,
      padding: EdgeInsets.symmetric(
        horizontal: ResponsiveHelper.contentPadding(context),
        vertical: 48,
      ),
      child: Column(
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              if (isDesktop) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(flex: 3, child: _buildBrandCol(context)),
                    Expanded(
                        flex: 2,
                        child: _buildLinksCol(context, 'Shop', [
                          _LinkItem(
                              'Wood-Pressed Oils', '/shop?category=cat_oils'),
                          _LinkItem('Pure Spices', '/shop?category=cat_spices'),
                          _LinkItem('Pure Honey', '/shop?category=cat_honey'),
                          _LinkItem('Everyday Essentials',
                              '/shop?category=cat_essentials'),
                          _LinkItem('All Products', '/shop'),
                        ])),
                    Expanded(
                        flex: 2,
                        child: _buildLinksCol(context, 'Customer Support', [
                          _LinkItem('Our Story', '/our-story'),
                          _LinkItem('Contact Us', '/contact'),
                          _LinkItem('FAQ', '/faq'),
                          _LinkItem('Track Order', '/account/orders'),
                        ])),
                    Expanded(
                        flex: 2,
                        child: _buildLinksCol(context, 'Legal & Policies', [
                          _LinkItem('Privacy Policy', '/privacy-policy'),
                          _LinkItem('Terms & Conditions', '/terms'),
                          _LinkItem('Shipping Policy', '/shipping-policy'),
                          _LinkItem('Refund Policy', '/return-policy'),
                        ])),
                  ],
                );
              } else {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildBrandCol(context),
                    const SizedBox(height: 32),
                    Wrap(
                      spacing: 32,
                      runSpacing: 32,
                      children: [
                        SizedBox(
                          width: 160,
                          child: _buildLinksCol(context, 'Shop', [
                            _LinkItem('Oils', '/shop?category=cat_oils'),
                            _LinkItem('Spices', '/shop?category=cat_spices'),
                            _LinkItem('Honey', '/shop?category=cat_honey'),
                            _LinkItem(
                                'Essentials', '/shop?category=cat_essentials'),
                            _LinkItem('All Products', '/shop'),
                          ]),
                        ),
                        SizedBox(
                          width: 160,
                          child: _buildLinksCol(context, 'Support', [
                            _LinkItem('Our Story', '/our-story'),
                            _LinkItem('Contact Us', '/contact'),
                            _LinkItem('FAQ', '/faq'),
                            _LinkItem('My Orders', '/account/orders'),
                          ]),
                        ),
                        SizedBox(
                          width: 160,
                          child: _buildLinksCol(context, 'Policies', [
                            _LinkItem('Privacy Policy', '/privacy-policy'),
                            _LinkItem('Terms & Conditions', '/terms'),
                            _LinkItem('Shipping Policy', '/shipping-policy'),
                            _LinkItem('Refund Policy', '/return-policy'),
                          ]),
                        ),
                      ],
                    ),
                  ],
                );
              }
            },
          ),
          const SizedBox(height: 40),
          const Divider(color: AppColors.secondaryNaturalGreen),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  '© ${DateTime.now().year} ${AppConstants.appName} (${AppConstants.appNameBengali}). All rights reserved. ${AppConstants.meaning}',
                  style: const TextStyle(
                    color: AppColors.textLight,
                    fontSize: 12,
                  ),
                ),
              ),
              InkWell(
                onTap: () async {
                  final Uri uri = Uri.parse(AppConstants.facebookUrl);
                  if (await canLaunchUrl(uri)) {
                    await launchUrl(uri, mode: LaunchMode.externalApplication);
                  }
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.secondaryNaturalGreen,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.facebook,
                    color: AppColors.textWhite,
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBrandCol(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Image.asset(
              AssetConstants.logoPng,
              height: 40,
              errorBuilder: (_, __, ___) => Image.asset(
                AssetConstants.logoJpg,
                height: 40,
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              AppConstants.appName,
              style: TextStyle(
                fontFamily: 'Playfair Display',
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.textWhite,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const Text(
          AppConstants.tagline,
          style: TextStyle(
            color: AppColors.warmGoldAccent,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Delivering cold-pressed oils, unadulterated ground spices, pure wild honey, and daily groceries right to your doorstep.',
          style: TextStyle(
            color: AppColors.textLight,
            fontSize: 13,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 16),
        const Row(
          children: [
            Icon(Icons.location_on, size: 16, color: AppColors.warmGoldAccent),
            SizedBox(width: 6),
            Expanded(
              child: Text(
                AppConstants.storeAddressBengali,
                style: TextStyle(
                  fontFamily: 'Hind Siliguri',
                  color: AppColors.textWhite,
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildLinksCol(
      BuildContext context, String title, List<_LinkItem> links) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontFamily: 'Playfair Display',
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.warmGoldAccent,
          ),
        ),
        const SizedBox(height: 16),
        ...links.map((link) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: InkWell(
                onTap: () => context.go(link.path),
                child: Text(
                  link.label,
                  style: const TextStyle(
                    color: AppColors.textWhite,
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
              ),
            )),
      ],
    );
  }
}

class _LinkItem {
  final String label;
  final String path;
  _LinkItem(this.label, this.path);
}
