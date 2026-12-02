import 'social_platform.dart';

class ConnectedAccount {
  final SocialPlatform platform;
  final String displayName; // e.g. "Ahmed Tech"
  final String handle; // e.g. "@ahmedtech"
  final bool connected;
  final String lastSynced;

  const ConnectedAccount({
    required this.platform,
    required this.displayName,
    required this.handle,
    this.connected = true,
    this.lastSynced = '2 min ago',
  });

  ConnectedAccount copyWith({bool? connected}) => ConnectedAccount(
        platform: platform,
        displayName: displayName,
        handle: handle,
        connected: connected ?? this.connected,
        lastSynced: lastSynced,
      );
}
