import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'dart:typed_data';
import 'package:provider/provider.dart';

import 'package:kumes_kontolu/utils/app_strings.dart';
import 'package:kumes_kontolu/theme/app_theme.dart';
import 'package:kumes_kontolu/services/ai_service.dart';
import 'package:kumes_kontolu/widgets/dashed_rect.dart';

class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  XFile? _imageFile;
  Uint8List? _imageBytes;
  bool _isAnalyzing = false;

  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage(ImageSource source) async {
    final XFile? selectedImage = await _picker.pickImage(source: source);
    if (selectedImage != null) {
      final bytes = await selectedImage.readAsBytes();
      setState(() {
        _imageFile = selectedImage;
        _imageBytes = bytes;
      });
    }
  }

  Future<void> _analyzeImage() async {
    if (_imageBytes == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(AppStrings.noImageSelected)));
      return;
    }

    setState(() {
      _isAnalyzing = true;
    });

    try {
      final aiService = context.read<AiService>();
      final result = await aiService.predict(
        _imageBytes!,
        filename: _imageFile?.name,
      );

      if (mounted) {
        context.goNamed(
          'result',
          extra: {
            'labelKey': result.labelKey,
            'confidence': result.confidence,
            'imageBytes': _imageBytes, // Pass image bytes to result screen
          },
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('AI servisine ulaşılamıyor. Lütfen tekrar deneyin.'),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isAnalyzing = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.scanScreenTitle)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              AppStrings.scanScreenSubtitle,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(color: AppTheme.mutedTextColor),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            GestureDetector(
              onTap: () => _pickImage(ImageSource.gallery),
              child: _imageFile == null
                  ? DashedRect(
                      color: AppTheme.mutedTextColor,
                      strokeWidth: 2.0,
                      gap: 8.0,
                      child: Container(
                        height: 200,
                        alignment: Alignment.center,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.upload_file,
                              size: 50,
                              color: AppTheme.mutedTextColor,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              AppStrings.uploadPhotoTitle,
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: AppTheme.primaryTextColor,
                                  ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              AppStrings.uploadPhotoSubtitle,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(color: AppTheme.mutedTextColor),
                            ),
                          ],
                        ),
                      ),
                    )
                  : Container(
                      height: 200,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(
                          AppTheme.borderRadius,
                        ),
                        image: DecorationImage(
                          image: FileImage(File(_imageFile!.path)),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _pickImage(ImageSource.camera),
                    icon: const Icon(Icons.camera_alt),
                    label: Text(AppStrings.camera),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _pickImage(ImageSource.gallery),
                    icon: const Icon(Icons.photo_library),
                    label: Text(AppStrings.gallery),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            _isAnalyzing
                ? Card(
                    color: AppTheme.successBgColor,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(
                              AppTheme.successColor,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Text(
                            AppStrings.analyzing,
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(
                                  color: AppTheme.successColor,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ],
                      ),
                    ),
                  )
                : ElevatedButton.icon(
                    onPressed: _analyzeImage,
                    icon: const Icon(Icons.science),
                    label: Text(AppStrings.analyzeButton),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                    ),
                  ),
            const SizedBox(height: 32),
            Text(
              AppStrings.disclaimer,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: AppTheme.mutedTextColor),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
