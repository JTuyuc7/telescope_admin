import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:shop_t/auth/auth_service.dart';
import 'package:shop_t/pages/add_telescope_page.dart';
import 'package:shop_t/pages/brand_page.dart';
import 'package:shop_t/pages/dashboard_page.dart';
import 'package:shop_t/pages/description_page.dart';
import 'package:shop_t/pages/login_page.dart';
import 'package:shop_t/pages/report_page.dart';
import 'package:shop_t/pages/telescope_details.dart';
import 'package:shop_t/pages/view_telescope_page.dart';
import 'package:shop_t/providers/telescope_provider.dart';
import 'firebase_options.dart';


// Define a top-level named handler which background/terminated messages will
// call. Be sure to annotate the handler with `@pragma('vm:entry-point')` above the
// function to ensure it is not tree-shaken away.
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // If you're going to use other Firebase services in the background, such as Firestore,
  // make sure you call `initializeApp` before using other Firebase services.
  // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // print('Handling a background message: ${message.messageId}');
  if(message.notification != null) {
    print('Message also contained a notification: ${message.notification!.title}');
  }

  print('data: ${message.data['value']}');
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // Set the background messaging handler early on, as a named top-level function
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  // subscribe to a topic
  await FirebaseMessaging.instance.subscribeToTopic('orders');

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => TelescopeProvider()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
      ),
      routerConfig: _router,
      builder: EasyLoading.init(),
    );
  }

  final _router = GoRouter(
    initialLocation: DashboardPage.routeName,
    debugLogDiagnostics: true,
    redirect: (context, state) {
      // Implement authentication check logic here
      // For example, you can check if the user is authenticated and redirect accordingly
      if (AuthService.currentUser == null) {
        return LoginPage.routeName;
      }
      return null; // No redirection
    },
    routes: [
      GoRoute(
        path: LoginPage.routeName,
        name: LoginPage.routeName,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: DashboardPage.routeName,
        name: DashboardPage.routeName,
        builder: (context, state) => const DashboardPage(),
        routes: [
          GoRoute(
            path: AddTelescopePage.routeName,
            name: AddTelescopePage.routeName,
            builder: (context, state) => const AddTelescopePage(),
          ),
          GoRoute(
            path: ViewTelescopePage.routeName,
            name: ViewTelescopePage.routeName,
            builder: (context, state) => const ViewTelescopePage(),
            routes: [
              GoRoute(
                name: TelescopeDetails.routeName,
                path: TelescopeDetails.routeName,
                builder: (context, state) =>
                    TelescopeDetails(telescopeId: state.extra! as String),
                routes: [
                  GoRoute(
                    name: DescriptionPage.routeName,
                    path: DescriptionPage.routeName,
                    builder: (context, state) =>
                        DescriptionPage(id: state.extra! as String),
                  ),
                ],
              ),
            ],
          ),
          GoRoute(
            path: BrandPage.routeName,
            name: BrandPage.routeName,
            builder: (context, state) => const BrandPage(),
          ),
          GoRoute(
            path: ReportPage.routeName,
            name: ReportPage.routeName,
            builder: (context, state) => const ReportPage(),
          ),
        ],
      ),
    ],
  );
}
