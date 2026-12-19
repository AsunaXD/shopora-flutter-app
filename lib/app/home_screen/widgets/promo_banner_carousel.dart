import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../constants/constants.dart';
import '../state.dart';

class PromoBannerData {
  const PromoBannerData({
    required this.badge,
    required this.title,
    required this.subtitlePrefix,
    required this.highlight,
    required this.cta,
    required this.gradient,
    required this.accentColor,
    required this.icon,
    required this.filterChip,
  });

  final String badge;
  final String title;
  final String subtitlePrefix;
  final String highlight;
  final String cta;
  final List<Color> gradient;
  final Color accentColor;
  final IconData icon;
  final ProductFilterChip filterChip;
}

/// `#SpecialForYou` horizontal promo banner carousel with indicator dots.
class PromoBannerCarousel extends StatelessWidget {
  const PromoBannerCarousel({
    super.key,
    required this.controller,
    required this.activeIndex,
    required this.onPageChanged,
    required this.onBannerTap,
    required this.onSeeAllTap,
  });

  final PageController controller;
  final int activeIndex;
  final ValueChanged<int> onPageChanged;
  final ValueChanged<ProductFilterChip> onBannerTap;
  final VoidCallback onSeeAllTap;

  static const _banners = <PromoBannerData>[
    PromoBannerData(
      badge: 'Limited time!',
      title: 'Get Special Offer',
      subtitlePrefix: 'Up to',
      highlight: '40%',
      cta: 'Shop Now',
      gradient: [Color(0xFF232526), Color(0xFF414345)],
      accentColor: AppColors.primary,
      icon: Icons.local_offer_rounded,
      filterChip: ProductFilterChip.bestValue,
    ),
    PromoBannerData(
      badge: 'Free Shipping',
      title: 'Orders Over \$100',
      subtitlePrefix: 'Use code',
      highlight: 'SAVE10',
      cta: 'Explore',
      gradient: [Color(0xFF1E293B), Color(0xFF334155)],
      accentColor: Color(0xFFF59E0B),
      icon: Icons.local_shipping_rounded,
      filterChip: ProductFilterChip.topRated,
    ),
    PromoBannerData(
      badge: 'Flash Picks',
      title: 'Deals Under \$50',
      subtitlePrefix: 'Fresh',
      highlight: 'Picks',
      cta: 'View Deals',
      gradient: [Color(0xFF7F1D1D), Color(0xFFD93838)],
      accentColor: Color(0xFFFBBF24),
      icon: Icons.bolt_rounded,
      filterChip: ProductFilterChip.under50,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 18.h),
      child: Column(
        children: [
          Padding(
            padding:
                EdgeInsets.symmetric(horizontal: AppSpacing.screenHorizontal.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('#SpecialForYou', style: AppTextStyles.titleLarge),
                TextButton(onPressed: onSeeAllTap, child: const Text('See All')),
              ],
            ),
          ),
          SizedBox(height: 6.h),
          SizedBox(
            height: 142.h,
            child: PageView.builder(
              controller: controller,
              padEnds: false,
              itemCount: _banners.length,
              onPageChanged: onPageChanged,
              itemBuilder: (context, index) {
                final banner = _banners[index];
                return Padding(
                  padding: EdgeInsets.only(
                    left: index == 0 ? AppSpacing.screenHorizontal.w : 10.w,
                    right: index == _banners.length - 1
                        ? AppSpacing.screenHorizontal.w
                        : 0,
                  ),
                  child: _PromoBannerCard(
                    data: banner,
                    onTap: () => onBannerTap(banner.filterChip),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 10.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(_banners.length, (i) {
              final active = i == activeIndex;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                margin: EdgeInsets.symmetric(horizontal: 3.w),
                width: active ? 20.w : 7.w,
                height: 7.h,
                decoration: BoxDecoration(
                  color: active ? AppColors.primary : AppColors.border,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull.r),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

class _PromoBannerCard extends StatelessWidget {
  const _PromoBannerCard({required this.data, required this.onTap});

  final PromoBannerData data;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: data.gradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 9.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.16),
                      borderRadius:
                          BorderRadius.circular(AppSpacing.radiusFull.r),
                    ),
                    child: Text(
                      data.badge,
                      style: AppTextStyles.labelSmall
                          .copyWith(color: Colors.white, fontSize: 10.sp),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.titleMedium.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      RichText(
                        text: TextSpan(
                          style: AppTextStyles.bodySmall.copyWith(
                            color: Colors.white.withValues(alpha: 0.8),
                          ),
                          children: [
                            TextSpan(text: '${data.subtitlePrefix} '),
                            TextSpan(
                              text: data.highlight,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 22.sp,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  width: 52.r,
                  height: 52.r,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(data.icon, size: 28.sp, color: Colors.white),
                ),
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: data.accentColor,
                    borderRadius:
                        BorderRadius.circular(AppSpacing.radiusFull.r),
                  ),
                  child: Text(
                    data.cta,
                    style: AppTextStyles.labelSmall.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
