import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'package:kumes_kontolu/theme/app_theme.dart';
import 'package:kumes_kontolu/utils/app_strings.dart';
import 'package:kumes_kontolu/services/session_service.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _showSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.profileScreenTitle),
        actions: [
          IconButton(
            onPressed: () => _showSnackbar(context, AppStrings.snackbarSoon),
            icon: const Icon(Icons.edit_outlined),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // User Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      child: Text(
                        'M', // Placeholder for user initial
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Theme.of(context).colorScheme.onPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppStrings.userName,
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.primaryTextColor,
                                ),
                          ),
                          Text(
                            AppStrings.userEmail,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: AppTheme.mutedTextColor),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            // General Settings
            Text(
              AppStrings.generalSettings,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onBackground,
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Column(
                children: [
                  _buildSettingsItem(
                    context,
                    AppStrings.languageSetting,
                    AppStrings.languageValue,
                    () => _showSnackbar(context, AppStrings.snackbarSoon),
                  ),
                  Divider(height: 1, color: Theme.of(context).dividerColor),
                  _buildSettingsItem(
                    context,
                    AppStrings.themeSetting,
                    AppStrings.themeValue,
                    () => _showSnackbar(context, AppStrings.snackbarSoon),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            // About Section
            Text(
              AppStrings.aboutSection,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onBackground,
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Column(
                children: [
                  _buildSettingsItem(
                    context,
                    AppStrings.aboutApp,
                    '',
                    () => _showSnackbar(context, AppStrings.snackbarSoon),
                  ),
                  Divider(height: 1, color: Theme.of(context).dividerColor),
                  _buildSettingsItem(
                    context,
                    AppStrings.privacyPolicy,
                    '',
                    () => _showSnackbar(context, AppStrings.snackbarSoon),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            // Actions
            OutlinedButton.icon(
              onPressed: () => _showSnackbar(context, AppStrings.snackbarSoon),
              icon: const Icon(Icons.upload_file),
              label: Text(AppStrings.exportHistory),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () async {
                await context.read<SessionService>().logout();
                if (context.mounted) {
                  context.goNamed('login');
                }
              },
              icon: const Icon(Icons.logout),
              label: Text(AppStrings.logout),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.dangerColor,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
            const SizedBox(height: 32),
            Text(
              AppStrings.appVersion,
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: AppTheme.mutedTextColor),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsItem(
    BuildContext context,
    String title,
    String value,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Theme.of(context).colorScheme.onBackground,
              ),
            ),
            Row(
              children: [
                Text(
                  value,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.mutedTextColor,
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
