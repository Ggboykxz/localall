import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/auth/presentation/screens/forgot_password_screen.dart';
import '../../features/auth/presentation/screens/phone_login_screen.dart';
import '../../features/shared/presentation/screens/main_screen.dart';
import '../../features/announcement/presentation/screens/home_screen.dart';
import '../../features/announcement/presentation/screens/announcement_detail_screen.dart';
import '../../features/announcement/presentation/screens/create_announcement_screen.dart';
import '../../features/search/presentation/screens/search_screen.dart';
import '../../features/booking/presentation/screens/booking_screen.dart';
import '../../features/booking/presentation/screens/bookings_list_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/announcement/presentation/bloc/announcement_bloc.dart';
import '../../core/utils/service_locator.dart';
import '../../domain/repositories/announcement_repository.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/login',
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/forgot-password',
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: '/phone-login',
        builder: (context, state) => const PhoneLoginScreen(),
      ),
      GoRoute(
        path: '/main',
        builder: (context, state) => MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => AnnouncementBloc(announcementRepository: sl())),
          ],
          child: const MainScreen(),
        ),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => BlocProvider(
          create: (_) => AnnouncementBloc(announcementRepository: sl()),
          child: const HomeScreen(),
        ),
      ),
      GoRoute(
        path: '/search',
        builder: (context, state) => const SearchScreen(),
      ),
      GoRoute(
        path: '/announcement-detail',
        builder: (context, state) {
          final id = state.extra as String;
          return BlocProvider(
            create: (_) => AnnouncementBloc(announcementRepository: sl()),
            child: AnnouncementDetailScreen(announcementId: id),
          );
        },
      ),
      GoRoute(
        path: '/create-announcement',
        builder: (context, state) => BlocProvider(
          create: (_) => AnnouncementBloc(announcementRepository: sl()),
          child: const CreateAnnouncementScreen(),
        ),
      ),
      GoRoute(
        path: '/booking',
        builder: (context, state) {
          final announcement = state.extra;
          return BookingScreen(announcement: announcement as dynamic);
        },
      ),
      GoRoute(
        path: '/bookings',
        builder: (context, state) => const BookingsListScreen(),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
    ],
  );
}