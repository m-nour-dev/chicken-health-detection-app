import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:kumes_kontolu/theme/app_theme.dart';
import 'package:kumes_kontolu/utils/app_strings.dart';
import 'package:kumes_kontolu/models/prediction_result.dart';

class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key, required this.predictionResult});

  final Map<String, dynamic> predictionResult;

  @override
  Widget build(BuildContext context) {
    final result = PredictionResult(
      labelKey: predictionResult['labelKey'],
      confidence: predictionResult['confidence'],
    );

    final bool isHealthy = result.labelKey == 'healthy';
    final String riskText = isHealthy
        ? AppStrings.lowRisk
        : AppStrings.highRisk;
    final Color riskPillColor = isHealthy
        ? AppTheme.successColor
        : AppTheme.dangerColor;
    final String diagnosisTitle = isHealthy
        ? AppStrings.healthyDiagnosisTitle
        : AppStrings.cocciDiagnosisTitle;
    final String overviewText = isHealthy
        ? AppStrings.healthyOverview
        : AppStrings.cocciOverview;
    final List<String> preventionList = isHealthy
        ? [AppStrings.healthyPrevention1, AppStrings.healthyPrevention2]
        : [AppStrings.cocciPrevention1, AppStrings.cocciPrevention2];
    final List<String> treatmentList = isHealthy
        ? [AppStrings.healthyTreatment1, AppStrings.healthyTreatment2]
        : [AppStrings.cocciTreatment1, AppStrings.cocciTreatment2];
    final String whenVetText = isHealthy
        ? AppStrings.healthyWhenVet
        : AppStrings.cocciWhenVet;

    return Scaffold(
      appBar: AppBar(title: Text(AppStrings.reportScreenTitle)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              color: riskPillColor,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Text(
                  riskText,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              diagnosisTitle,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onBackground,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              AppStrings.diagnosisDate,
              style: Theme.of(
                context,
              ).textTheme.labelLarge?.copyWith(color: AppTheme.mutedTextColor),
            ),
            const SizedBox(height: 24),
            Text(
              AppStrings.aiConfidenceLabel,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onBackground,
              ),
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: result.confidence,
              backgroundColor: AppTheme.mutedTextColor.withOpacity(0.3),
              color: riskPillColor,
              minHeight: 10,
            ),
            const SizedBox(height: 4),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                '${(result.confidence * 100).toStringAsFixed(0)}%',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: AppTheme.mutedTextColor),
              ),
            ),
            const SizedBox(height: 32),
            _buildSection(
              context,
              Icons.info_outline,
              AppStrings.overviewSection,
              overviewText,
            ),
            const SizedBox(height: 24),
            _buildSection(
              context,
              Icons.shield_outlined,
              AppStrings.preventionSection,
              null,
              listItems: preventionList,
            ),
            const SizedBox(height: 24),
            _buildSection(
              context,
              Icons.healing_outlined,
              AppStrings.treatmentSection,
              null,
              listItems: treatmentList,
            ),
            const SizedBox(height: 24),
            _buildCalloutSection(
              context,
              AppStrings.whenVetSection,
              whenVetText,
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () =>
                  context.goNamed('result', extra: predictionResult),
              icon: const Icon(Icons.arrow_back),
              label: Text(AppStrings.backToResult),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(AppStrings.saveReportDisabled)),
              ),
              icon: const Icon(Icons.save),
              label: Text(AppStrings.saveReport),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(
    BuildContext context,
    IconData icon,
    String title,
    String? content, {
    List<String>? listItems,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: 8),
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onBackground,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (content != null)
          Text(
            content,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: AppTheme.primaryTextColor),
          ),
        if (listItems != null)
          ...listItems.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.check,
                    size: 20,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      item,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onBackground,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildCalloutSection(
    BuildContext context,
    String title,
    String content,
  ) {
    return Card(
      color: AppTheme.dangerBgColor,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.dangerColor,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              content,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onBackground,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
