import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../constants/constants.dart';
import '../../routes/routes.dart';
import 'provider.dart';

/// Clean white Login screen matching the reference layout while preserving the app's color palette.
/// Demo auth: accepts any input (e.g. `111111` / `111111`) or Skip directly to Home.
class LoginView extends ConsumerStatefulWidget {
  const LoginView({super.key});

  @override
  ConsumerState<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends ConsumerState<LoginView> {
  final _emailController = TextEditingController(text: '111111');
  final _passwordController = TextEditingController(text: '111111');

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _onSignIn() async {
    FocusScope.of(context).unfocus();
    final ok = await ref
        .read(loginControllerProvider.notifier)
        .demoLogin(
          username: _emailController.text,
          password: _passwordController.text,
        );
    if (ok && mounted) {
      context.goToHome();
    }
  }

  void _onSkip() {
    FocusScope.of(context).unfocus();
    ref.read(loginControllerProvider.notifier).skipLogin();
    context.goToHome();
  }

  void _showDemoNotice(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: AppColors.charcoal,
          content: Text(
            message,
            style: AppTextStyles.bodySmall.copyWith(color: Colors.white),
          ),
        ),
      );
  }

  OutlineInputBorder _fieldBorder(Color color, {double width = 1.1}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  @override
  Widget build(BuildContext context) {
    final loginState = ref.watch(loginControllerProvider);
    final isLoading = loginState.status == LoginStatus.loading;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Stack(
        children: [
          // Subtle decorative top-right ring (matches reference screenshot)
          Positioned(
            top: -85.h,
            right: -75.w,
            child: IgnorePointer(
              child: Container(
                width: 220.r,
                height: 220.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.12),
                    width: 24.r,
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(22.w, 8.h, 22.w, 24.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Top bar: Skip button on the right
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: isLoading ? null : _onSkip,
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.textSecondary,
                          padding: EdgeInsets.symmetric(
                            horizontal: 8.w,
                            vertical: 4.h,
                          ),
                          minimumSize: Size.zero,
                        ),
                        child: Text(
                          'Skip',
                          style: AppTextStyles.bodyLarge.copyWith(
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 14.h),

                  // App logo aligned left
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Image.asset(
                      AppImages.logo,
                      width: 50.r,
                      height: 50.r,
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(height: 12.h),

                  // Title & subtitle
                  Text(
                    'Welcome Back!',
                    style: AppTextStyles.display.copyWith(
                      fontSize: 28.sp,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    'Sign in to access your ${AppConstants.appName} account & orders',
                    style: AppTextStyles.bodyMedium.copyWith(
                      fontSize: 13.5.sp,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  SizedBox(height: 14.h),

                  // Centered illustration
                  Center(
                    child: Image.asset(
                      AppImages.login,
                      height: 150.h,
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(height: 18.h),

                  // Email Address field
                  Text(
                    'Email Address',
                    style: AppTextStyles.labelLarge.copyWith(fontSize: 13.5.sp),
                  ),
                  SizedBox(height: 8.h),
                  TextField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    style: AppTextStyles.bodyLarge,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: AppColors.surface,
                      hintText: 'alex@example.com',
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 14.w,
                        vertical: 14.h,
                      ),
                      prefixIcon: Icon(
                        Icons.mail_outline_rounded,
                        size: 20.sp,
                        color: AppColors.textSecondary,
                      ),
                      border: _fieldBorder(AppColors.border),
                      enabledBorder: _fieldBorder(AppColors.border),
                      focusedBorder: _fieldBorder(
                        AppColors.primary,
                        width: 1.4,
                      ),
                    ),
                  ),
                  SizedBox(height: 16.h),

                  // Password field
                  Text(
                    'Password',
                    style: AppTextStyles.labelLarge.copyWith(fontSize: 13.5.sp),
                  ),
                  SizedBox(height: 8.h),
                  TextField(
                    controller: _passwordController,
                    obscureText: loginState.obscurePassword,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _onSignIn(),
                    style: AppTextStyles.bodyLarge,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: AppColors.surface,
                      hintText: '••••••••••',
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 14.w,
                        vertical: 14.h,
                      ),
                      prefixIcon: Icon(
                        Icons.lock_outline_rounded,
                        size: 20.sp,
                        color: AppColors.textSecondary,
                      ),
                      suffixIcon: IconButton(
                        onPressed: () => ref
                            .read(loginControllerProvider.notifier)
                            .togglePasswordVisibility(),
                        icon: Icon(
                          loginState.obscurePassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          size: 20.sp,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      border: _fieldBorder(AppColors.border),
                      enabledBorder: _fieldBorder(AppColors.border),
                      focusedBorder: _fieldBorder(
                        AppColors.primary,
                        width: 1.4,
                      ),
                    ),
                  ),
                  SizedBox(height: 6.h),

                  // Forgot Password link
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () => _showDemoNotice(
                        'Demo mode: enter any credentials or tap Skip.',
                      ),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.primary,
                        padding: EdgeInsets.symmetric(vertical: 4.h),
                        minimumSize: Size.zero,
                      ),
                      child: Text(
                        'Forgot Password?',
                        style: AppTextStyles.labelLarge.copyWith(
                          color: AppColors.primary,
                          fontSize: 13.sp,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 14.h),

                  // Sign In button
                  SizedBox(
                    height: 52.h,
                    child: ElevatedButton(
                      onPressed: isLoading ? null : _onSignIn,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: AppColors.textOnPrimary,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14.r),
                        ),
                      ),
                      child: isLoading
                          ? SizedBox(
                              width: 22.r,
                              height: 22.r,
                              child: const CircularProgressIndicator(
                                strokeWidth: 2.5,
                                color: Colors.white,
                              ),
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text('Sign In', style: AppTextStyles.button),
                                SizedBox(width: 8.w),
                                Icon(Icons.arrow_forward_rounded, size: 18.sp),
                              ],
                            ),
                    ),
                  ),
                  SizedBox(height: 22.h),

                  // Or continue with divider
                  Row(
                    children: [
                      const Expanded(child: Divider()),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12.w),
                        child: Text(
                          'Or continue with',
                          style: AppTextStyles.bodySmall.copyWith(
                            fontSize: 12.5.sp,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                      const Expanded(child: Divider()),
                    ],
                  ),
                  SizedBox(height: 16.h),

                  // Three pill-outlined social buttons
                  Row(
                    children: [
                      Expanded(
                        child: _SocialPillButton(
                          onTap: _onSkip,
                          child: Text(
                            'G',
                            style: TextStyle(
                              fontSize: 20.sp,
                              fontWeight: FontWeight.w800,
                              color: const Color(0xFF4285F4),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: _SocialPillButton(
                          onTap: _onSkip,
                          child: Icon(
                            Icons.apple_rounded,
                            size: 24.sp,
                            color: AppColors.charcoal,
                          ),
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: _SocialPillButton(
                          onTap: _onSkip,
                          child: Icon(
                            Icons.facebook_rounded,
                            size: 24.sp,
                            color: const Color(0xFF1877F2),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 22.h),

                  // Bottom Sign Up prompt
                  Center(
                    child: Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          "Don't have an account? ",
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        GestureDetector(
                          onTap: _onSkip,
                          child: Text(
                            'Sign Up',
                            style: AppTextStyles.labelLarge.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SocialPillButton extends StatelessWidget {
  const _SocialPillButton({required this.onTap, required this.child});

  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.radiusFull.r),
      child: Container(
        height: 46.h,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusFull.r),
          border: Border.all(color: AppColors.border, width: 1.1),
        ),
        child: Center(child: child),
      ),
    );
  }
}
