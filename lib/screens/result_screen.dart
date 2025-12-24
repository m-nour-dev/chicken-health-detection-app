import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:kumes_kontolu/theme/app_theme.dart';
import 'package:kumes_kontolu/utils/app_strings.dart';
import 'package:kumes_kontolu/models/prediction_result.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.predictionResult});

  final Map<String, dynamic> predictionResult;

  @override
  Widget build(BuildContext context) {
    final result = PredictionResult(
      labelKey: predictionResult['labelKey'],
      confidence: predictionResult['confidence'],
    );
    final Uint8List? imageBytes = predictionResult['imageBytes'];

    final bool isHealthy = result.labelKey == 'healthy';
    final String title = AppStrings.resultScreenTitle;
    final Color bgColor = isHealthy
        ? AppTheme.successBgColor
        : AppTheme.dangerBgColor;
    final IconData icon = isHealthy ? Icons.check_circle : Icons.warning;
    final String headline = isHealthy
        ? AppStrings.healthyHeadline
        : AppStrings.cocciHeadline;
    final String? subheadline = isHealthy ? null : AppStrings.cocciSubheadline;
    final String confidenceText =
        '${AppStrings.confidenceRate} ${(result.confidence * 100).toStringAsFixed(0)}%';
    final String aiOpinion = isHealthy
        ? AppStrings.healthyAiOpinion
        : AppStrings.cocciAiOpinion;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(title),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Icon(
                icon,
                size: 80,
                color: isHealthy ? AppTheme.successColor : AppTheme.dangerColor,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              headline,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: isHealthy ? AppTheme.successColor : AppTheme.dangerColor,
              ),
              textAlign: TextAlign.center,
            ),
            if (subheadline != null) ...[
              const SizedBox(height: 8),
              Text(
                subheadline,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: isHealthy
                      ? AppTheme.successColor
                      : AppTheme.dangerColor,
                ),
                textAlign: TextAlign.center,
              ),
            ],
            const SizedBox(height: 16),
            Chip(
              label: Text(confidenceText),
              backgroundColor: isHealthy
                  ? AppTheme.successColor
                  : AppTheme.dangerColor,
              labelStyle: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            ),
            const SizedBox(height: 32),
            if (imageBytes != null)
              Container(
                height: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppTheme.borderRadius),
                  image: DecorationImage(
                    image: MemoryImage(imageBytes),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.scanDatetime,
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: AppTheme.mutedTextColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      AppStrings.scanId,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryTextColor,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      AppStrings.analysisCompleted,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.mutedTextColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            if (isHealthy) // Only for healthy variant
              Row(
                children: [
                  Expanded(
                    child: _buildInfoCard(
                      context,
                      AppStrings.accuracy,
                      AppStrings.high,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildInfoCard(
                      context,
                      AppStrings.status,
                      AppStrings.stable,
                    ),
                  ),
                ],
              ),
            const SizedBox(height: 32),
            Text(
              AppStrings.aiOpinionTitle,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryTextColor,
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  aiOpinion,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.primaryTextColor,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () {
                context.goNamed('report', extra: predictionResult);
              },
              icon: const Icon(Icons.description),
              label: Text(AppStrings.viewReportButton),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () => context.goNamed('scan'),
              child: Text(AppStrings.rescanButton),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context, String title, String value) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.labelSmall?.copyWith(color: AppTheme.mutedTextColor),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryTextColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
