
import 'package:flutter/material.dart';
import 'package:shop_t/models/dashboard_model.dart';

class DashboardItemView extends StatelessWidget {
  final DashboardModel model;
  final Function(String) onPress;
  const DashboardItemView({super.key, required this.model, required this.onPress});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onPress(model.routeName),
      child: Card(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(model.iconData, size: 48),
            const SizedBox(height: 10),
            Text(model.title, style: Theme.of(context).textTheme.titleLarge),
          ],
        ),
      ),
    );
  }
}
