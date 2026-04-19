import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../theme/app_theme.dart';
import '../../core/constants/app_constants.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/announcement/presentation/bloc/announcement_bloc.dart';
import '../../features/booking/presentation/bloc/booking_bloc.dart';
import '../../features/search/presentation/bloc/search_bloc.dart';
import '../../core/utils/service_locator.dart';
import '../../core/services/notification_service.dart';
import 'router/app_router.dart';

class LocAllApp extends StatelessWidget {
  const LocAllApp({super.key});

  @override
  Widget build(BuildContext context) {
    NotificationService().initialize();
    
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(
          create: (_) => AuthBloc(authRepository: sl())..add(CheckAuthStatus()),
        ),
        BlocProvider<AnnouncementBloc>(
          create: (_) => AnnouncementBloc(announcementRepository: sl()),
        ),
        BlocProvider<BookingBloc>(
          create: (_) => BookingBloc(bookingRepository: sl()),
        ),
        BlocProvider<SearchBloc>(
          create: (_) => SearchBloc(announcementRepository: sl()),
        ),
      ],
      child: MaterialApp.router(
        title: AppConstants.appName,
        theme: AppTheme.lightTheme,
        debugShowCheckedModeBanner: false,
        routerConfig: AppRouter.router,
      ),
    );
  }
}