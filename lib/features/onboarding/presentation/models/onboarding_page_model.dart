// models/onboarding_page_model.dart
import 'package:hall_manager/core/utils/app_assets.dart';
import 'package:hall_manager/l10n/app_localizations.dart';

class OnboardingPageModel {
  final String image;
  final String title;
  final String description;

  const OnboardingPageModel({
    required this.image,
    required this.title,
    required this.description,
  });

  static List<OnboardingPageModel> pages(AppLocalizations l10n) => [
    OnboardingPageModel(
      image: AppAssets.onboardingControl,
      title: l10n.onboardingControlTitle,
      description: l10n.onboardingControlDesc,
    ),
    OnboardingPageModel(
      image: AppAssets.onboardingAutomation,
      title: l10n.onboardingAutomationTitle,
      description: l10n.onboardingAutomationDesc,
    ),
    OnboardingPageModel(
      image: AppAssets.onboardingMonitoring,
      title: l10n.onboardingMonitoringTitle,
      description: l10n.onboardingMonitoringDesc,
    ),
  ];
}