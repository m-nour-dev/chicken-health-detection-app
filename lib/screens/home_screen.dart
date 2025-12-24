import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:kumes_kontolu/theme/app_theme.dart';
import 'package:kumes_kontolu/utils/app_strings.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.homeTab),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              backgroundColor: Theme.of(context).colorScheme.primary,
              child: Text(
                'MN',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onPrimary,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStrings.greeting,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: AppTheme.mutedTextColor,
              ),
            ),
            Text(
              AppStrings.userName,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryTextColor,
              ),
            ),
            const SizedBox(height: 32),
            Text(
              AppStrings.lastScanResult,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryTextColor,
              ),
            ),
            const SizedBox(height: 16),
            // Last Result Card
            Stack(
              children: [
                Container(
                  height: 180,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppTheme.borderRadius),
                    image: const DecorationImage(
                      image: NetworkImage(
                        'https://lh3.googleusercontent.com/aida-public/AB6AXuCyAkRyIbNzXBPR59406MNA28x7VFdwzwSLl8smJZhlr9o6q3R-zXGqK78bZ1J5yPDqW_C9FQPYrFCz0Wa6Z9bKqa0HnKlYKqVDLt0who0fSm_OC2wTdVEPp4_RTU_IpEG7dFqUw5u9mXQmRCrhfrx8Wv8b0AoLiqROx5W4DDm_VknCbfHpWAo_Xn_OvtqMGYXi-ANVmJ10j1OMq92cwhVGoroOYPc-l4gJ_e5X2NCYpoRFL5XJkQ4lDxUH5ylXokzUUW9dMNwhzlM',
                      ), // Placeholder image
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                // Positioned.fill(
                //   child: Container(
                //     decoration: BoxDecoration(
                //       borderRadius: BorderRadius.circular(
                //         AppTheme.borderRadius,
                //       ),
                //       gradient: LinearGradient(
                //         begin: Alignment.topCenter,
                //         end: Alignment.bottomCenter,
                //         colors: [
                //           Colors.transparent,
                //           Colors.black.withOpacity(0.6),
                //         ],
                //       ),
                //     ),
                //   ),
                // ),
                // Positioned(
                //   bottom: 16,
                //   left: 16,
                //   right: 16,
                //   child: Card(
                //     color: Colors.white.withOpacity(0.9),
                //     child: Padding(
                //       padding: const EdgeInsets.all(16.0),
                //       child: Column(
                //         crossAxisAlignment: CrossAxisAlignment.start,
                //         children: [
                //           Text(
                //             AppStrings.lastScanTime,
                //             style: Theme.of(context).textTheme.labelMedium
                //                 ?.copyWith(color: AppTheme.mutedTextColor),
                //           ),
                //           const SizedBox(height: 4),
                //           Text(
                //             AppStrings.lastScanId,
                //             style: Theme.of(context).textTheme.titleSmall
                //                 ?.copyWith(
                //                   fontWeight: FontWeight.bold,
                //                   color: AppTheme.primaryTextColor,
                //                 ),
                //           ),
                //           const SizedBox(height: 8),
                //           Row(
                //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //             children: [
                //               Text(
                //                 AppStrings.lastScanStatus,
                //                 style: Theme.of(context).textTheme.bodySmall
                //                     ?.copyWith(color: AppTheme.mutedTextColor),
                //               ),
                //               Text(
                //                 '98${AppStrings.confidenceSuffix}', // Mock confidence
                //                 style: Theme.of(context).textTheme.bodySmall
                //                     ?.copyWith(
                //                       fontWeight: FontWeight.bold,
                //                       color: Theme.of(
                //                         context,
                //                       ).colorScheme.primary,
                //                     ),
                //               ),
                //             ],
                //           ),
                //           const Divider(height: 16, thickness: 1),
                //           Row(
                //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //             children: [
                //               Text(
                //                 AppStrings.vetConsultation,
                //                 style: Theme.of(context).textTheme.bodySmall,
                //               ),
                //               Text(
                //                 AppStrings.details,
                //                 style: Theme.of(context).textTheme.bodySmall
                //                     ?.copyWith(
                //                       fontWeight: FontWeight.bold,
                //                       color: Theme.of(
                //                         context,
                //                       ).colorScheme.primary,
                //                     ),
                //               ),
                //             ],
                //           ),
                //         ],
                //       ),
                //     ),
                //   ),
                // ),
              ],
            ),
            const SizedBox(height: 32),
            Text(
              AppStrings.statisticsTitle,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryTextColor,
              ),
            ),
            const SizedBox(height: 16),
            // Statistics Cards
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildStatCard(context, AppStrings.totalLabel, '124'),
                _buildStatCard(context, AppStrings.healthyLabel, '110'),
                _buildStatCard(context, AppStrings.coccidiosisLabel, '14'),
              ],
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () => context.goNamed('scan'),
              icon: const Icon(Icons.camera_alt),
              label: Text(AppStrings.startNewScan),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: () => context.goNamed('history'),
              icon: const Icon(Icons.history),
              label: Text(AppStrings.scanHistory),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
            const SizedBox(height: 32),
            Text(
              AppStrings.tipsTitle,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryTextColor,
              ),
            ),
            const SizedBox(height: 16),
            // Tips Cards
            _buildTipCard(
              context,
              AppStrings.waterHygieneTitle,
              AppStrings.waterHygieneText,
            ),
            const SizedBox(height: 16),
            _buildTipCard(
              context,
              AppStrings.temperatureTitle,
              AppStrings.temperatureText,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(BuildContext context, String label, String value) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Text(
                label,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: AppTheme.mutedTextColor),
              ),
              const SizedBox(height: 8),
              Text(
                value,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryTextColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTipCard(BuildContext context, String title, String text) {
    return Card(
      color: AppTheme.successBgColor,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.successColor,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              text,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.primaryTextColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
