import 'package:flutter_test/flutter_test.dart';
import 'package:simply_publish/models/mock_data.dart';

void main() {
  test('mock user is Ahmed Khan', () {
    expect(MockData.user.firstName, 'Ahmed');
    expect(MockData.analytics.length, 4);
  });
}
