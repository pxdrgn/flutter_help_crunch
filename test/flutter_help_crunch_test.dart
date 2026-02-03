import 'package:flutter_help_crunch/flutter_help_crunch.dart';
import 'package:flutter_help_crunch/src/flutter_help_crunch_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';

// Manual mock that extends the platform interface
class MockFlutterHelpCrunchPlatform extends FlutterHelpCrunchPlatform {
  int initializeCallCount = 0;
  FHCConfiguration? lastConfiguration;
  FHCUser? lastUser;
  FHCTheme? lastTheme;

  int logoutCallCount = 0;

  int sendMessageCallCount = 0;
  String? lastMessage;
  bool? lastIsForceNewChat;

  int showChatScreenCallCount = 0;
  bool showChatScreenResult = true;

  int updateUserCallCount = 0;
  FHCUser? lastUpdateUser;

  @override
  Future<void> initialize({
    required FHCConfiguration configuration,
    required FHCUser user,
    FHCTheme? theme,
  }) async {
    initializeCallCount++;
    lastConfiguration = configuration;
    lastUser = user;
    lastTheme = theme;
  }

  @override
  Future<void> logout() async {
    logoutCallCount++;
  }

  @override
  Future<void> sendMessage({
    required String message,
    required bool isForceNewChat,
  }) async {
    sendMessageCallCount++;
    lastMessage = message;
    lastIsForceNewChat = isForceNewChat;
  }

  @override
  Future<bool> showChatScreen() async {
    showChatScreenCallCount++;
    return showChatScreenResult;
  }

  @override
  Future<void> updateUser({required FHCUser user}) async {
    updateUserCallCount++;
    lastUpdateUser = user;
  }

  void reset() {
    initializeCallCount = 0;
    lastConfiguration = null;
    lastUser = null;
    lastTheme = null;
    logoutCallCount = 0;
    sendMessageCallCount = 0;
    lastMessage = null;
    lastIsForceNewChat = null;
    showChatScreenCallCount = 0;
    showChatScreenResult = true;
    updateUserCallCount = 0;
    lastUpdateUser = null;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FlutterHelpCrunch flutterHelpCrunch;
  late MockFlutterHelpCrunchPlatform mockPlatform;

  setUp(() {
    mockPlatform = MockFlutterHelpCrunchPlatform();
    flutterHelpCrunch = FlutterHelpCrunch.withPlatform(mockPlatform);
  });

  tearDown(() {
    mockPlatform.reset();
  });

  group('FlutterHelpCrunch', () {
    final testConfiguration = FHCConfiguration(
      organization: 'test-org',
      applicationId: 123,
      applicationSecret: 'test-secret',
    );

    final testUser = FHCUser(
      id: 'user-123',
      name: 'Test User',
      email: 'test@example.com',
      phone: '+1234567890',
    );

    group('initialize', () {
      test('should call platform initialize with correct parameters', () async {
        await flutterHelpCrunch.initialize(
          configuration: testConfiguration,
          user: testUser,
        );

        expect(mockPlatform.initializeCallCount, 1);
        expect(mockPlatform.lastConfiguration, testConfiguration);
        expect(mockPlatform.lastUser, testUser);
        expect(mockPlatform.lastTheme, isNull);
      });

      test('should call platform initialize with theme', () async {
        const testTheme = FHCTheme(
          primaryColor: 0xFF000000,
        );

        await flutterHelpCrunch.initialize(
          configuration: testConfiguration,
          user: testUser,
          theme: testTheme,
        );

        expect(mockPlatform.initializeCallCount, 1);
        expect(mockPlatform.lastConfiguration, testConfiguration);
        expect(mockPlatform.lastUser, testUser);
        expect(mockPlatform.lastTheme, testTheme);
      });
    });

    group('logout', () {
      test('should call platform logout', () async {
        await flutterHelpCrunch.logout();

        expect(mockPlatform.logoutCallCount, 1);
      });
    });

    group('sendMessage', () {
      test('should call platform sendMessage with correct parameters', () async {
        await flutterHelpCrunch.sendMessage(
          message: 'Hello!',
          isForceNewChat: true,
        );

        expect(mockPlatform.sendMessageCallCount, 1);
        expect(mockPlatform.lastMessage, 'Hello!');
        expect(mockPlatform.lastIsForceNewChat, isTrue);
      });

      test('should call platform sendMessage with isForceNewChat false', () async {
        await flutterHelpCrunch.sendMessage(
          message: 'Follow up',
          isForceNewChat: false,
        );

        expect(mockPlatform.sendMessageCallCount, 1);
        expect(mockPlatform.lastMessage, 'Follow up');
        expect(mockPlatform.lastIsForceNewChat, isFalse);
      });
    });

    group('showChatScreen', () {
      test('should return true when platform returns true', () async {
        mockPlatform.showChatScreenResult = true;

        final result = await flutterHelpCrunch.showChatScreen();

        expect(mockPlatform.showChatScreenCallCount, 1);
        expect(result, isTrue);
      });

      test('should return false when platform returns false', () async {
        mockPlatform.showChatScreenResult = false;

        final result = await flutterHelpCrunch.showChatScreen();

        expect(mockPlatform.showChatScreenCallCount, 1);
        expect(result, isFalse);
      });
    });

    group('updateUser', () {
      test('should call platform updateUser with correct parameters', () async {
        await flutterHelpCrunch.updateUser(user: testUser);

        expect(mockPlatform.updateUserCallCount, 1);
        expect(mockPlatform.lastUpdateUser, testUser);
      });
    });
  });
}
