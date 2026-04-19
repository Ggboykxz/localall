import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/utils/service_locator.dart';
import '../../../../domain/repositories/auth_repository.dart';
import '../bloc/auth_bloc.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AuthBloc(authRepository: sl())..add(CheckAuthStatus()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Mon Profil'),
          actions: [
            IconButton(
              icon: const Icon(Icons.settings),
              onPressed: () {},
            ),
          ],
        ),
        body: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            if (state is AuthAuthenticated) {
              return SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Center(
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 50,
                            backgroundColor: AppColors.primaryLight,
                            child: Text(
                              state.user.name.isNotEmpty ? state.user.name[0].toUpperCase() : '?',
                              style: AppTextStyles.h1.copyWith(color: AppColors.textOnPrimary),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(state.user.name, style: AppTextStyles.h3),
                          const SizedBox(height: 4),
                          Text(state.user.email, style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary)),
                          if (state.user.isVerified) ...[
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.success.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.verified, size: 16, color: AppColors.success),
                                  const SizedBox(width: 4),
                                  Text('Vérifié', style: AppTextStyles.bodySmall.copyWith(color: AppColors.success)),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                    _buildMenuItem(
                      icon: Icons.list_alt,
                      title: 'Mes annonces',
                      subtitle: 'Gérer mes publications',
                      onTap: () {},
                    ),
                    _buildMenuItem(
                      icon: Icons.favorite,
                      title: 'Favoris',
                      subtitle: 'Mes annonces sauvegardées',
                      onTap: () {},
                    ),
                    _buildMenuItem(
                      icon: Icons.bookmark,
                      title: 'Réservations',
                      subtitle: 'Mes locations en cours',
                      onTap: () {},
                    ),
                    _buildMenuItem(
                      icon: Icons.history,
                      title: 'Historique',
                      subtitle: 'Transactions passées',
                      onTap: () {},
                    ),
                    const Divider(height: 32),
                    _buildMenuItem(
                      icon: Icons.help_outline,
                      title: 'Aide & Support',
                      subtitle: 'FAQ et contact',
                      onTap: () {},
                    ),
                    _buildMenuItem(
                      icon: Icons.info_outline,
                      title: 'À propos',
                      subtitle: 'Version 1.0.0',
                      onTap: () {},
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () {
                          context.read<AuthBloc>().add(SignOut());
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.error,
                          side: const BorderSide(color: AppColors.error),
                        ),
                        child: const Text('Déconnexion'),
                      ),
                    ),
                  ],
                ),
              );
            }
            return const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: AppColors.primary),
      ),
      title: Text(title, style: AppTextStyles.bodyLarge),
      subtitle: Text(subtitle, style: AppTextStyles.bodySmall),
      trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
      onTap: onTap,
    );
  }
}