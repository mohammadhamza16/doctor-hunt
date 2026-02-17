import 'package:doctor_hunt/core/router/route_names.dart';
import 'package:doctor_hunt/features/auth/view/forgot_password_view.dart';
import 'package:doctor_hunt/features/auth/view/login_view.dart';
import 'package:doctor_hunt/features/auth/view/register_view.dart';
import 'package:doctor_hunt/features/diagonistic/view/diagonistic_view.dart';
import 'package:doctor_hunt/features/doctor_appointment/view/doctor_appointment_view.dart';
import 'package:doctor_hunt/features/doctor_details/view/doctor_details_view.dart';
import 'package:doctor_hunt/features/fav_doctor/view/fav_doctor_view.dart';
import 'package:doctor_hunt/features/find_doctor/view/find_doctor_view.dart';
import 'package:doctor_hunt/features/help/view/help_center_view.dart';
import 'package:doctor_hunt/features/home/view/home_view.dart';
import 'package:doctor_hunt/features/my_doctors/view/my_doctor_view.dart';
import 'package:doctor_hunt/features/medical_record/view/all_record_view.dart';
import 'package:doctor_hunt/features/medical_record/view/medical_record_view.dart';
import 'package:doctor_hunt/features/onboarding/view/on_boarding_view.dart';
import 'package:doctor_hunt/features/patient_details/views/add_patient_view.dart';
import 'package:doctor_hunt/features/popular_doctor/view/popular_doctor_view.dart';
import 'package:doctor_hunt/features/privacy/view/privacy_view.dart';
import 'package:doctor_hunt/features/select_time/view/select_time_view.dart';
import 'package:doctor_hunt/features/splash/view/splash_view.dart';
import 'package:doctor_hunt/features/settings/view/setting_view.dart';
import 'package:flutter/material.dart';

class AppRouter {
  /// This generates routes for the app
  static Route<dynamic> onGenerateRoute(
    RouteSettings settings, {
    bool isDarkMode = false,
    Function(bool)? onThemeChanged,
  }) {
    switch (settings.name) {
      // Splash Screen Route
      case RouteNames.splash:
        return MaterialPageRoute(
          builder: (_) => const SplashView(),
          settings: settings,
        );

      // Onboarding Screen Route
      case RouteNames.onboarding:
        return MaterialPageRoute(
          builder: (_) => const OnBoardingView(),
          settings: settings,
        );

      // Login Screen Route
      case RouteNames.login:
        return MaterialPageRoute(
          builder: (_) => const LoginView(),
          settings: settings,
        );

      // Register Screen Route
      case RouteNames.register:
        return MaterialPageRoute(
          builder: (_) => const RegisterView(),
          settings: settings,
        );

      // Forgot Password Screen Route
      case RouteNames.forgotPassword:
        return MaterialPageRoute(
          builder: (_) => const ForgotPasswordView(),
          settings: settings,
        );

      // Home Screen Route
      case RouteNames.home:
        return MaterialPageRoute(
          builder: (_) => const HomeView(),
          settings: settings,
        );

      // Find Doctor Screen Route
      case RouteNames.findDoctor:
        return MaterialPageRoute(
          builder: (_) => const FindDoctorView(),
          settings: settings,
        );

      // Doctor Details Screen Route
      case RouteNames.doctorDetails:
        return MaterialPageRoute(
          builder: (_) => const DoctorDetailsView(),
          settings: settings,
          fullscreenDialog: true,
        );

      // Doctor Appointment Screen Route
      case RouteNames.doctorAppointment:
        return MaterialPageRoute(
          builder: (_) => const DoctorAppointmentView(),
          settings: settings,
        );

      // Select Time Screen Route
      case RouteNames.selectTime:
        return MaterialPageRoute(
          builder: (_) => const SelectTimeView(),
          settings: settings,
        );

      // Favorite Doctor Screen Route
      case RouteNames.favDoctor:
        return MaterialPageRoute(
          builder: (_) => const FavouriteDoctorsView(),
          settings: settings,
        );

      // My Doctors Screen Route (Recently Appointed)
      case RouteNames.myDoctors:
        return MaterialPageRoute(
          builder: (_) => const MyDoctorsView(),
          settings: settings,
        );

      // Medical Record Screen Route
      case RouteNames.medicalRecord:
        return MaterialPageRoute(
          builder: (_) => const MedicalRecordsView(),
          settings: settings,
        );

      // All Records Screen Route
      case RouteNames.allRecords:
        return MaterialPageRoute(
          builder: (_) => const AllRecordsScreen(),
          settings: settings,
        );

      // Settings Screen Route
      case RouteNames.settings:
        return MaterialPageRoute(
          builder: (_) => SettingsScreen(
            isDarkMode: isDarkMode,
            onThemeChanged: onThemeChanged,
          ),
          settings: settings,
        );

      // Help Center Screen Route
      case RouteNames.helpCenter:
        return MaterialPageRoute(
          builder: (_) => const HelpCenterScreen(),
          settings: settings,
        );

      // Popular Doctor Screen Route
      case RouteNames.popularDoctor:
        return MaterialPageRoute(
          builder: (_) => const DoctorListingScreen(),
          settings: settings,
        );

      // Privacy Screen Route
      case RouteNames.privacy:
        return MaterialPageRoute(
          builder: (_) => const PrivacyPolicyScreen(),
          settings: settings,
        );

      // Patient Details Screen Route
      case RouteNames.patientDetails:
        return MaterialPageRoute(
          builder: (_) => const PatientDetailsView(),
          settings: settings,
        );

      // Diagnostic Screen Route
      case RouteNames.diagnostic:
        return MaterialPageRoute(
          builder: (_) => const DiagnosticsView(),
          settings: settings,
        );

      // Default route (not found)
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            appBar: AppBar(title: const Text('Page Not Found')),
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
          settings: settings,
        );
    }
  }
}
