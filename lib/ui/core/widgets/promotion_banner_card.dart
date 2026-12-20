import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:life_system/l10n/app_localizations.dart';
import 'package:life_system/ui/core/viewmodels/promotion_banner_viewmodel.dart';
import 'package:life_system/ui/core/viewmodels/navigation_viewmodel.dart';

class PromotionBannerCard extends StatefulWidget {
  final int dimensionId;

  const PromotionBannerCard({
    super.key,
    required this.dimensionId,
  });

  @override
  State<PromotionBannerCard> createState() => _PromotionBannerCardState();
}

class _PromotionBannerCardState extends State<PromotionBannerCard> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<PromotionBannerViewModel>().loadPromotionForDimension(widget.dimensionId);
      }
    });
  }

  @override
  void didUpdateWidget(covariant PromotionBannerCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.dimensionId != widget.dimensionId) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          context.read<PromotionBannerViewModel>().loadPromotionForDimension(widget.dimensionId);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<PromotionBannerViewModel>();
    final l10n = AppLocalizations.of(context)!;

    if (!viewModel.isVisible) {
      return const SizedBox.shrink();
    }

    final promo = viewModel.currentPromotion;
    if (promo == null) {
      return const SizedBox.shrink();
    }

    final navViewModel = context.read<NavigationViewModel>();
    final currentDimensionName = navViewModel.currentDimension.name;

    return Container(
      constraints: const BoxConstraints(
        minHeight: 120,
        maxHeight: 140,
      ),
      margin: const EdgeInsets.only(bottom: 12.0),
      child: Card(
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
          side: BorderSide(
            color: Theme.of(context).colorScheme.outlineVariant,
            width: 1.0,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {
            // Navigate directly to the program acquisition / store view
            context.push('/purchase_fitness_programs');
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Top row: Tag & Close ("X") button
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 2.0),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.primaryContainer,
                            borderRadius: BorderRadius.circular(4.0),
                          ),
                          child: Text(
                            '$currentDimensionName • ${l10n.promotionsFeaturedTag}',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.onPrimaryContainer,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 24,
                      width: 24,
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        iconSize: 18,
                        tooltip: l10n.promotionsDismissTooltip,
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          viewModel.dismiss();
                        },
                      ),
                    ),
                  ],
                ),
                // Middle: Title & Description
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          promo.titleKey,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          promo.descriptionKey,
                          style: Theme.of(context).textTheme.bodySmall,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
                // Bottom row: Action button
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    '${l10n.promotionsDiscoverButton} →',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

