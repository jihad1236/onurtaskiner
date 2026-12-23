import 'package:flutter/material.dart';

import '../../../../core/responsive/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/portfolio_work.dart';

class WorkCard extends StatelessWidget {
  const WorkCard({required this.work, required this.author, super.key});

  final PortfolioWork work;
  final String author;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(12.r),
      child: SizedBox(
        height: 150.h,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(work.image, fit: BoxFit.cover),
            const DecoratedBox(
              decoration: BoxDecoration(gradient: AppColors.photoScrim),
            ),
            Positioned(
              left: 16.w,
              right: 16.w,
              bottom: 12.h,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    work.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.titleMedium?.copyWith(
                      color: AppColors.white,
                    ),
                  ),
                  Text(
                    author,
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.secondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
