import 'social_platform.dart';

class Kpi {
  final String label;
  final String value;

  const Kpi(this.label, this.value);
}

class PlatformAnalytics {
  final SocialPlatform platform;
  final String accountName;
  final List<Kpi> kpis; // exactly 4 -> 2x2 grid
  final String trendTitle; // "Views trend" / "Reach trend"
  final List<double> trend; // 7 points -> W1..W4 labels

  const PlatformAnalytics({
    required this.platform,
    required this.accountName,
    required this.kpis,
    required this.trendTitle,
    required this.trend,
  });
}
