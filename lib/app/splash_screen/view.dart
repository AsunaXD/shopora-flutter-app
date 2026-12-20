import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../constants/constants.dart';
import '../../routes/routes.dart';
import 'provider.dart';

/// Custom splash screen showcasing the brand illustration and logo assets.
class SplashView extends ConsumerStatefulWidget {
  const SplashView({super.key});

  @override
  ConsumerState<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends ConsumerState<SplashView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animController;
  late final Animation<double> _fadeIn;
  late final Animation<double> _scaleUp;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 850),
    )..forward();
    _fadeIn = CurvedAnimation(parent: _animController, curve: Curves.easeOut);
    _scaleUp = Tween<double>(begin: 0.90, end: 1.0).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOutBack),
    );
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final splashState = ref.watch(splashControllerProvider);

    ref.listen<SplashState>(splashControllerProvider, (previous, next) {
      if (next.status == SplashStatus.ready &&
          previous?.status != SplashStatus.ready) {
        context.goToLogin();
      }
    });

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Stack(
        children: [
          Positioned(
            top: -120.h,
            right: -90.w,
            child: Container(
              width: 300.r,
              height: 300.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withValues(alpha: 0.08),
              ),
            ),
          ),
          Positioned(
            bottom: -140.h,
            left: -100.w,
            child: Container(
              width: 320.r,
              height: 320.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primarySoft.withValues(alpha: 0.85),
              ),
            ),
          ),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenHorizontal.w,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: IntrinsicHeight(
                    child: Column(
                      children: [
                        const Spacer(flex: 2),
                        FadeTransition(
                          opacity: _fadeIn,
                          child: ScaleTransition(
                            scale: _scaleUp,
                            child: Image.asset(
                              AppImages.splash,
                              height: 290.h,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        SizedBox(height: 20.h),
                        FadeTransition(
                          opacity: _fadeIn,
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    AppImages.logo,
                                    width: 34.r,
                                    height: 34.r,
                                    fit: BoxFit.contain,
                                  ),
                                  SizedBox(width: 8.w),
                                  RichText(
                                    text: TextSpan(
                                      style: AppTextStyles.display
                                          .copyWith(fontSize: 30.sp),
                                      children: const [
                                        TextSpan(
                                          text: 'Shop',
                                          style: TextStyle(
                                              color: AppColors.primary),
                                        ),
                                        TextSpan(
                                          text: 'ora',
                                          style: TextStyle(
                                              color: AppColors.charcoal),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 10.h),
                              RichText(
                                textAlign: TextAlign.center,
                                text: TextSpan(
                                  style: AppTextStyles.headline.copyWith(
                                    fontSize: 20.sp,
                                    fontWeight: FontWeight.w700,
                                  ),
                                  children: const [
                                    TextSpan(
                                      text: 'Your Shopping ',
                                      style:
                                          TextStyle(color: AppColors.primary),
                                    ),
                                    TextSpan(
                                        text: 'Destination\nfor Everything'),
                                  ],
                                ),
                              ),
                              SizedBox(height: 10.h),
                              Text(
                                'Curated fashion, jewelry & electronics delivered right to your door.',
                                textAlign: TextAlign.center,
                                style: AppTextStyles.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                        const Spacer(flex: 2),
                        if (splashState.status == SplashStatus.error) ...[
                          Text(
                            splashState.errorMessage ?? 'Something went wrong.',
                            textAlign: TextAlign.center,
                            style: AppTextStyles.bodyMedium
                                .copyWith(color: AppColors.error),
                          ),
                          SizedBox(height: 12.h),
                          ElevatedButton(
                            onPressed: () => ref
                                .read(splashControllerProvider.notifier)
                                .initialize(),
                            child: const Text('Retry'),
                          ),
                        ] else ...[
                          SizedBox(
                            width: 140.w,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusFull.r),
                              child: const LinearProgressIndicator(
                                minHeight: 4,
                                backgroundColor: AppColors.primarySoft,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                          SizedBox(height: 14.h),
                          TextButton(
                            onPressed: () => context.goToLogin(),
                            child: const Text('Get Started'),
                          ),
                        ],
                        SizedBox(height: 20.h),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
