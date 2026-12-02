class UserProfile {
  final String name;
  final String email;

  const UserProfile({required this.name, required this.email});

  String get firstName => name.split(' ').first;
}
