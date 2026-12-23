import 'package:flutter/material.dart';

import '../../../../core/responsive/sizer.dart';
import '../../domain/entities/event_service.dart';
import 'service_tile.dart';

class ServiceCarousel extends StatelessWidget {
  const ServiceCarousel({
    required this.services,
    required this.onSelected,
    super.key,
  });

  final List<EventService> services;
  final ValueChanged<EventService> onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: services.length,
        separatorBuilder: (_, _) => SizedBox(width: 12.w),
        itemBuilder: (context, index) => ServiceTile(
          service: services[index],
          onTap: () => onSelected(services[index]),
        ),
      ),
    );
  }
}
