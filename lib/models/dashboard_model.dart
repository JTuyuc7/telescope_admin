

import 'package:flutter/material.dart';
import 'package:shop_t/pages/brand_page.dart';
import 'package:shop_t/pages/view_telescope_page.dart';

import '../pages/add_telescope_page.dart';
import '../pages/report_page.dart';

class DashboardModel {
  final String title;
  final IconData iconData;
  final String routeName;

  const DashboardModel({
    required this.title,
    required this.iconData,
    required this.routeName,
  });


}

const List<DashboardModel> dashboardModelList = [
  DashboardModel(
    title: 'Add Products',
    iconData: Icons.add,
    routeName: AddTelescopePage.routeName,
  ),
  DashboardModel(
    title: 'View Telescopes',
    iconData: Icons.visibility,
    routeName: ViewTelescopePage.routeName,
  ),
  DashboardModel(
    title: 'Brand Management',
    iconData: Icons.category,
    routeName: BrandPage.routeName,
  ),
  DashboardModel(
    title: 'Report',
    iconData: Icons.bar_chart,
    routeName: ReportPage.routeName,
  ),
  // DashboardModel(
  //   title: 'Customers',
  //   iconData: 'assets/icons/customers_icon.png',
  //   routeName: '/customers',
  // ),
  // DashboardModel(
  //   title: 'Analytics',
  //   iconData: 'assets/icons/analytics_icon.png',
  //   routeName: '/analytics',
  // ),
];