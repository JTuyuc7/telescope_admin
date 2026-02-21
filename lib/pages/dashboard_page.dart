import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:shop_t/auth/auth_service.dart';
import 'package:shop_t/pages/login_page.dart';
import 'package:shop_t/providers/telescope_provider.dart';

import '../customWidgets/dashboard_item_view.dart';
import '../models/dashboard_model.dart';

class DashboardPage extends StatefulWidget {
  static const String routeName = '/';

  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {

  Future<void> setupInteractedMessage() async {
    // Get any messages which caused the application to open from a terminated state.
    RemoteMessage? initialMessage =
        await FirebaseMessaging.instance.getInitialMessage();

    if (initialMessage != null) {
      _handleMessage(initialMessage);
    }

    // Also handle any interaction when the app is in the background via a Stream listener
    FirebaseMessaging.onMessageOpenedApp.listen(_handleMessage);
  }

  void _handleMessage(RemoteMessage message) {

    if(message.data['key'] == 'newOrder') {
      // Navigate to the orders page
      // context.goNamed('orders');
      print('New order received: ${message.data['value']}');
    }
  }

  void _logout() async {
    await AuthService.logout();
    // After logout, you can navigate to the login page or show a message
    if (mounted) {
      context.goNamed(LoginPage.routeName);
    }
  }

  @override
  void initState() {
    super.initState();
    setupInteractedMessage();
  }

  @override
  void didChangeDependencies() {
    Provider.of<TelescopeProvider>(context, listen: false).getAllBrands();

    // fetch all the telescopes to show the count in the dashboard
    Provider.of<TelescopeProvider>(context, listen: false).getAllTelescopes();

    super.didChangeDependencies();
    // Load dashboard items here if needed
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(icon: const Icon(Icons.logout), onPressed: _logout),
        ],
      ),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        itemCount: dashboardModelList.length,
        itemBuilder: (context, index) {
          final modelItem = dashboardModelList[index];
          return DashboardItemView(
            model: modelItem,
            onPress: (route) {
              context.goNamed(route);
            },
          );
        },
      ),
    );
  }
}
