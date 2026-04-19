import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_text_styles.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin - LocAll'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textOnPrimary,
      ),
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) => setState(() => _selectedIndex = index),
            labelType: NavigationRailLabelType.all,
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.dashboard),
                label: Text('Dashboard'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.announcement),
                label: Text('Annonces'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.people),
                label: Text('Utilisateurs'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.bookmark),
                label: Text('Réservations'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.report),
                label: Text('Signalements'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.analytics),
                label: Text('Statistiques'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.settings),
                label: Text('Paramètres'),
              ),
            ],
          ),
          const VerticalDivider(thickness: 1, width: 1),
          Expanded(
            child: _buildContent(),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    switch (_selectedIndex) {
      case 0:
        return _DashboardOverview();
      case 1:
        return _AnnouncementsManagement();
      case 2:
        return _UsersManagement();
      case 3:
        return _BookingsManagement();
      case 4:
        return _ReportsManagement();
      case 5:
        return _StatisticsView();
      case 6:
        return _SettingsView();
      default:
        return _DashboardOverview();
    }
  }
}

class _DashboardOverview extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Vue d\'ensemble', style: AppTextStyles.h2),
          const SizedBox(height: 24),
          Row(
            children: [
              _StatCard(title: 'Utilisateurs', value: '1,234', icon: Icons.people, color: AppColors.primary),
              const SizedBox(width: 16),
              _StatCard(title: 'Annonces', value: '567', icon: Icons.announcement, color: AppColors.secondary),
              const SizedBox(width: 16),
              _StatCard(title: 'Réservations', value: '89', icon: Icons.bookmark, color: AppColors.success),
              const SizedBox(width: 16),
              _StatCard(title: 'Revenus', value: '2.5M FCA', icon: Icons.attach_money, color: AppColors.info),
            ],
          ),
          const SizedBox(height: 32),
          Text('Annonces en attente de validation', style: AppTextStyles.h4),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: const Icon(Icons.announcement, color: AppColors.warning),
              title: const Text('Appartement F3 à Libreville'),
              subtitle: const Text('Soumis il y a 2 heures'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(icon: const Icon(Icons.check, color: AppColors.success), onPressed: () {}),
                  IconButton(icon: const Icon(Icons.close, color: AppColors.error), onPressed: () {}),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: const Icon(Icons.announcement, color: AppColors.warning),
              title: const Text('Voiture Toyota RAV4'),
              subtitle: const Text('Soumis il y a 5 heures'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(icon: const Icon(Icons.check, color: AppColors.success), onPressed: () {}),
                  IconButton(icon: const Icon(Icons.close, color: AppColors.error), onPressed: () {}),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({required this.title, required this.value, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Icon(icon, size: 32, color: color),
              const SizedBox(height: 8),
              Text(value, style: AppTextStyles.h3),
              Text(title, style: AppTextStyles.bodySmall),
            ],
          ),
        ),
      ),
    );
  }
}

class _AnnouncementsManagement extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Gestion des annonces', style: AppTextStyles.h2),
          const SizedBox(height: 24),
          Row(
            children: [
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.filter_list),
                label: const Text('Filtrer'),
              ),
              const SizedBox(width: 16),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.download),
                label: const Text('Exporter'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: DataTable(
              columns: const [
                DataColumn(label: Text('Titre')),
                DataColumn(label: Text('Catégorie')),
                DataColumn(label: Text('Propriétaire')),
                DataColumn(label: Text('Statut')),
                DataColumn(label: Text('Actions')),
              ],
              rows: [
                DataRow(cells: [
                  const DataCell(Text('Appartement F3')),
                  const DataCell(Text('Logement')),
                  const DataCell(Text('Jean Dupont')),
                  DataCell(Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: AppColors.success.withOpacity(0.2), borderRadius: BorderRadius.circular(12)), child: const Text('Active'))),
                  const DataCell(Row(children: [IconButton(icon: const Icon(Icons.visibility), onPressed: null), IconButton(icon: const Icon(Icons.edit), onPressed: null), IconButton(icon: Icon(Icons.delete, color: AppColors.error), onPressed: null)])),
                ]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _UsersManagement extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Gestion des utilisateurs', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          SizedBox(height: 24),
          Expanded(child: Center(child: Text('Liste des utilisateurs'))),
        ],
      ),
    );
  }
}

class _BookingsManagement extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Gestion des réservations', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          SizedBox(height: 24),
          Expanded(child: Center(child: Text('Liste des réservations'))),
        ],
      ),
    );
  }
}

class _ReportsManagement extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Signalements', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          SizedBox(height: 24),
          Expanded(child: Center(child: Text('Aucun signalement'))),
        ],
      ),
    );
  }
}

class _StatisticsView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Statistiques', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          SizedBox(height: 24),
          Expanded(child: Center(child: Text('Graphiques et analyses'))),
        ],
      ),
    );
  }
}

class _SettingsView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Paramètres', style: AppTextStyles.h2),
          const SizedBox(height: 24),
          Card(
            child: ListTile(
              leading: const Icon(Icons.notifications),
              title: const Text('Notifications'),
              trailing: Switch(value: true, onChanged: (_) {}),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              leading: const Icon(Icons.security),
              title: const Text('Vérification des utilisateurs'),
              trailing: Switch(value: true, onChanged: (_) {}),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              leading: const Icon(Icons.monetization_on),
              title: const Text('Commission'),
              subtitle: const Text('10%'),
              trailing: const Icon(Icons.edit),
            ),
          ),
        ],
      ),
    );
  }
}