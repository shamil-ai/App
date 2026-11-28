import 'package:go_router/go_router.dart';
import 'screens/home_screen.dart';
import 'screens/projects_screen.dart';
import 'screens/fest_screen.dart';
import 'screens/alif_gallery_screen.dart';
import 'screens/admission_screen.dart';
import 'screens/login_candidate_screen.dart';
import 'screens/candidate_dashboard_screen.dart';
import 'screens/contact_screen.dart';

/// Route table mirroring every HTML page on https://manhajulhidaya.vercel.app/.
class AppRouter {
  AppRouter._();

  static const String home = '/';
  static const String indexHtml = '/index.html';
  static const String projects = '/manhaj-projects.html';
  static const String fest = '/Manhajul-fest.html';
  static const String gallery = '/alif-gallery.html';
  static const String admission = '/admission.html';
  static const String login = '/login-candidate.html';
  static const String dashboard = '/candidate-dashboard.html';
  static const String contact = '/contact.html';

  static final GoRouter router = GoRouter(
    initialLocation: home,
    routes: [
      GoRoute(
        path: home,
        builder: (context, state) => HomeScreen(
          initialSection: state.uri.queryParameters['section'],
        ),
      ),
      GoRoute(
        path: indexHtml,
        builder: (context, state) => HomeScreen(
          initialSection: state.uri.queryParameters['section'],
        ),
      ),
      GoRoute(
        path: projects,
        builder: (context, state) => const ProjectsScreen(),
      ),
      GoRoute(
        path: fest,
        builder: (context, state) => FestScreen(
          initialSection: state.uri.queryParameters['section'],
        ),
      ),
      GoRoute(
        path: gallery,
        builder: (context, state) => const AlifGalleryScreen(),
      ),
      GoRoute(
        path: admission,
        builder: (context, state) => const AdmissionScreen(),
      ),
      GoRoute(
        path: login,
        builder: (context, state) => const LoginCandidateScreen(),
      ),
      GoRoute(
        path: dashboard,
        builder: (context, state) => const CandidateDashboardScreen(),
      ),
      GoRoute(
        path: contact,
        builder: (context, state) => const ContactScreen(),
      ),
    ],
  );
}
