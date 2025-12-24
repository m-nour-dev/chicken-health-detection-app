import 'package:flutter/material.dart';
import 'package:kumes_kontolu/utils/app_strings.dart';

class HistoryPlaceholderScreen extends StatelessWidget {
  const HistoryPlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.historyTab)),
      body: Center(child: Text(AppStrings.comingSoon)),
    );
  }
}
