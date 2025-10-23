import 'package:doctor_avetarukma/view/appointments/appointments_view.dart';
import 'package:doctor_avetarukma/view/home/home_view.dart';
import 'package:doctor_avetarukma/view/login/login_view.dart';
import 'package:doctor_avetarukma/view/nav_bar.dart';
import 'package:doctor_avetarukma/view/patients/patient_view.dart';
import 'package:doctor_avetarukma/view/payments/payments_view.dart';
import 'package:doctor_avetarukma/view/splash_screen/splash_view.dart';
import 'package:go_router/go_router.dart';

class AppRoutes {
  static const splash = '/';
  static const login = '/login';
  static const home = '/home';
  static const homebar = '/homebar';
  static const patient = '/patient';
  static const payments = '/payments';
  static const appointments = '/appointments';

  static final GoRouter router = GoRouter(
    initialLocation: splash,
    routes: [
      GoRoute(
        path: splash,
        name: 'splash',
        builder: (context, state) => const SplashScreenView(),
      ),
      GoRoute(
        path: login,
        name: 'login',
        builder: (context, state) => const LoginView(),
      ),
      GoRoute(
        path: home,
        name: 'home',
        builder: (context, state) => const HomeView(),
      ),
      GoRoute(
        path: homebar,
        name: 'homebar',
        builder: (context, state) => const BottomNavExample(),
      ),
      GoRoute(
        path: patient,
        name: 'patient',
        builder: (context, state) => const PatientView(),
      ),
      GoRoute(
        path: payments,
        name: 'payments',
        builder: (context, state) => const PaymentsView(),
      ),
      GoRoute(
        path: appointments,
        name: 'appointments',
        builder: (context, state) => const AppointmentsView(),
      ),
    ],
  );
}
