import 'package:flutter_help_crunch/flutter_help_crunch.dart';
import 'package:flutter_help_crunch/src/flutter_help_crunch_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('FlutterHelpCrunchPlatform', () {
    test('should have correct default instance', () {
      final instance = FlutterHelpCrunchPlatform.instance;
      
      expect(instance, isNotNull);
      expect(instance, isA<FlutterHelpCrunchPlatform>());
    });

    test('should throw UnimplementedError for initialize', () async {
      final platform = _TestPlatform();
      
      expect(
        () => platform.initialize(
          configuration: FHCConfiguration(
            organization: 'test',
            applicationId: 1,
            applicationSecret: 'secret',
          ),
          user: FHCUser(id: 'test'),
        ),
        throwsA(isA<UnimplementedError>()),
      );
    });

    test('should throw UnimplementedError for logout', () async {
      final platform = _TestPlatform();
      
      expect(
        () => platform.logout(),
        throwsA(isA<UnimplementedError>()),
      );
    });

    test('should throw UnimplementedError for sendMessage', () async {
      final platform = _TestPlatform();
      
      expect(
        () => platform.sendMessage(message: 'test', isForceNewChat: false),
        throwsA(isA<UnimplementedError>()),
      );
    });

    test('should throw UnimplementedError for showChatScreen', () async {
      final platform = _TestPlatform();
      
      expect(
        () => platform.showChatScreen(),
        throwsA(isA<UnimplementedError>()),
      );
    });

    test('should throw UnimplementedError for updateUser', () async {
      final platform = _TestPlatform();
      
      expect(
        () => platform.updateUser(user: FHCUser(id: 'test')),
        throwsA(isA<UnimplementedError>()),
      );
    });

    test('should allow setting custom instance', () {
      final customPlatform = _CustomTestPlatform();
      
      FlutterHelpCrunchPlatform.instance = customPlatform;
      
      expect(FlutterHelpCrunchPlatform.instance, same(customPlatform));
    });
  });
}

class _TestPlatform extends FlutterHelpCrunchPlatform {
  // Uses default unimplemented methods
}

class _CustomTestPlatform extends FlutterHelpCrunchPlatform {
  @override
  Future<void> initialize({
    required FHCConfiguration configuration,
    required FHCUser user,
    FHCTheme? theme,
  }) async {
    // Custom implementation
  }

  @override
  Future<void> logout() async {
    // Custom implementation
  }

  @override
  Future<void> sendMessage({
    required String message,
    required bool isForceNewChat,
  }) async {
    // Custom implementation
  }

  @override
  Future<bool> showChatScreen() async {
    return true;
  }

  @override
  Future<void> updateUser({required FHCUser user}) async {
    // Custom implementation
  }
}
