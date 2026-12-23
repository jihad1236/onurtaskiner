import 'package:flutter/material.dart';

import '../../../../core/responsive/sizer.dart';
import '../../domain/entities/event_service.dart';

class ServiceTile extends StatelessWidget {
  const ServiceTile({required this.service, required this.onTap, super.key});

  final EventService service;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10.r),
              child: Image.asset(
                service.image,
                width: 116.w,
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(height: 6.h),
          Text(service.name, style: Theme.of(context).textTheme.titleSmall),
        ],
      ),
    );
  }
}
