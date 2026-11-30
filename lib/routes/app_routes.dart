import 'package:get/get.dart';
import '../views/area_view.dart';
import '../views/average_view.dart';
import '../views/home_view.dart';
import '../views/new_report_view.dart';
import '../views/notifications_view.dart';
import '../views/outages_view.dart';
import '../views/reporter_detail_view.dart';
import '../views/reporters_view.dart';
import '../views/reports_view.dart';
import '../views/splash_view.dart';

class AppRoutes {
  static const String splash = '/splash';
  static const String home = '/';
  static const String area = '/area';
  static const String reports = '/reports';
  static const String report = '/report';
  static const String outages = '/outages';
  static const String average = '/average';
  static const String reporters = '/reporters';
  static const String reporterDetail = '/reporter';
  static const String notifications = '/notifications';

  static final List<GetPage> pages = [
    GetPage(name: splash, page: () => const SplashView()),
    GetPage(name: home, page: () => const HomeView()),
    GetPage(name: area, page: () => const AreaView()),
    GetPage(name: reports, page: () => const ReportsView()),
    GetPage(name: report, page: () => const NewReportView()),
    GetPage(name: outages, page: () => const OutagesView()),
    GetPage(name: average, page: () => const AverageView()),
    GetPage(name: reporters, page: () => const ReportersView()),
    GetPage(name: reporterDetail, page: () => const ReporterDetailView()),
    GetPage(name: notifications, page: () => const NotificationsView()),
  ];
}