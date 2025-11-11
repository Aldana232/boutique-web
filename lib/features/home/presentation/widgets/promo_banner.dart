import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:boutique_app/core/constants/app_colors.dart';
import 'package:boutique_app/core/constants/app_sizes.dart';
import 'package:boutique_app/core/constants/app_strings.dart';

class PromoBanner extends StatefulWidget {
  final String title;
  final String subtitle;
  final String buttonText;
  final VoidCallback onButtonPressed;
  final Color? backgroundColor;
  final Color? textColor;

  const PromoBanner({
    super.key,
    this.title = AppStrings.promotionTitle,
    this.subtitle = AppStrings.promotionSubtitle,
    this.buttonText = AppStrings.shopNow,
    required this.onButtonPressed,
    this.backgroundColor,
    this.textColor,
  });

  @override
  State<PromoBanner> createState() => _PromoBannerState();
}

class _PromoBannerState extends State<PromoBanner>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.95,
      end: 1.05,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.7,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    // Animación continua
    _animationController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Opacity(
            opacity: _fadeAnimation.value,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(AppSizes.paddingL),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    widget.backgroundColor ?? AppColors.primaryColor,
                    (widget.backgroundColor ?? AppColors.primaryColor).withValues(alpha: 0.8),
                    AppColors.secondaryColor.withValues(alpha: 0.6),
                  ],
                ),
                borderRadius: BorderRadius.circular(AppSizes.radiusL),
                boxShadow: [
                  BoxShadow(
                    color: (widget.backgroundColor ?? AppColors.primaryColor).withValues(alpha: 0.3),
                    blurRadius: 15,
                    spreadRadius: 2,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.title,
                              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: widget.textColor ?? AppColors.textOnPrimary,
                              ),
                            ),
                            SizedBox(height: AppSizes.spaceS),
                            Text(
                              widget.subtitle,
                              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: (widget.textColor ?? AppColors.textOnPrimary).withValues(alpha: 0.9),
                                height: 1.3,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.all(AppSizes.paddingM),
                        decoration: BoxDecoration(
                          color: AppColors.textOnPrimary.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(AppSizes.radiusXL),
                        ),
                        child: Icon(
                          PhosphorIcons.percent(PhosphorIconsStyle.fill),
                          size: 32,
                          color: widget.textColor ?? AppColors.textOnPrimary,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: AppSizes.spaceL),
                  ElevatedButton.icon(
                    onPressed: () {
                      HapticFeedback.lightImpact();
                      widget.onButtonPressed();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.textOnPrimary,
                      foregroundColor: widget.backgroundColor ?? AppColors.primaryColor,
                      elevation: 8,
                      shadowColor: AppColors.textOnPrimary.withValues(alpha: 0.3),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppSizes.radiusM),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSizes.paddingL,
                        vertical: AppSizes.paddingM,
                      ),
                    ),
                    icon: Icon(
                      PhosphorIcons.shoppingBag(PhosphorIconsStyle.fill),
                      size: AppSizes.iconM,
                    ),
                    label: Text(
                      widget.buttonText,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}