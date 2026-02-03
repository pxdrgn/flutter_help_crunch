import 'package:flutter_help_crunch/flutter_help_crunch.dart';
import 'package:flutter_help_crunch/src/flutter_help_crunch_implement.dart';
import 'package:flutter_help_crunch/src/messages.g.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';

import 'flutter_help_crunch_implement_test.mocks.dart';

@GenerateMocks([FlutterHelpCrunchApi])
void main() {
  group('FlutterHelpCrunchImplement', () {
    late FlutterHelpCrunchImplement implementation;
    late MockFlutterHelpCrunchApi mockApi;

    setUp(() {
      mockApi = MockFlutterHelpCrunchApi();
      implementation = FlutterHelpCrunchImplement.withApi(mockApi);
    });

    group('initialize', () {
      test('should call API initialize with converted parameters', () async {
        final configuration = FHCConfiguration(
          organization: 'test-org',
          applicationId: 123,
          applicationSecret: 'test-secret',
        );
        final user = FHCUser(
          id: 'user-123',
          name: 'Test User',
          email: 'test@example.com',
        );

        when(mockApi.initialize(
          configuration: anyNamed('configuration'),
          user: anyNamed('user'),
          theme: anyNamed('theme'),
        )).thenAnswer((_) async {});

        await implementation.initialize(
          configuration: configuration,
          user: user,
        );

        verify(mockApi.initialize(
          configuration: configuration.toMessage(),
          user: user.toMessage(),
          theme: null,
        )).called(1);
      });

      test('should call API initialize with theme when provided', () async {
        final configuration = FHCConfiguration(
          organization: 'test-org',
          applicationId: 123,
          applicationSecret: 'test-secret',
        );
        final user = FHCUser(id: 'user-123');
        const theme = FHCTheme(
          primaryColor: 0xFFFFA635,
        );

        when(mockApi.initialize(
          configuration: anyNamed('configuration'),
          user: anyNamed('user'),
          theme: anyNamed('theme'),
        )).thenAnswer((_) async {});

        await implementation.initialize(
          configuration: configuration,
          user: user,
          theme: theme,
        );

        verify(mockApi.initialize(
          configuration: configuration.toMessage(),
          user: user.toMessage(),
          theme: theme.toMessage(),
        )).called(1);
      });
    });

    group('logout', () {
      test('should call API logout', () async {
        when(mockApi.logout()).thenAnswer((_) async {});

        await implementation.logout();

        verify(mockApi.logout()).called(1);
      });
    });

    group('sendMessage', () {
      test('should call API sendMessage with correct parameters', () async {
        when(mockApi.sendMessage(
          message: anyNamed('message'),
          isForceNewChat: anyNamed('isForceNewChat'),
        )).thenAnswer((_) async {});

        await implementation.sendMessage(
          message: 'Hello!',
          isForceNewChat: true,
        );

        verify(mockApi.sendMessage(
          message: 'Hello!',
          isForceNewChat: true,
        )).called(1);
      });

      test('should call API sendMessage with isForceNewChat false', () async {
        when(mockApi.sendMessage(
          message: anyNamed('message'),
          isForceNewChat: anyNamed('isForceNewChat'),
        )).thenAnswer((_) async {});

        await implementation.sendMessage(
          message: 'Follow up',
          isForceNewChat: false,
        );

        verify(mockApi.sendMessage(
          message: 'Follow up',
          isForceNewChat: false,
        )).called(1);
      });
    });

    group('showChatScreen', () {
      test('should return true when API returns true', () async {
        when(mockApi.showChatScreen()).thenAnswer((_) async => true);

        final result = await implementation.showChatScreen();

        expect(result, isTrue);
        verify(mockApi.showChatScreen()).called(1);
      });

      test('should return false when API returns false', () async {
        when(mockApi.showChatScreen()).thenAnswer((_) async => false);

        final result = await implementation.showChatScreen();

        expect(result, isFalse);
        verify(mockApi.showChatScreen()).called(1);
      });
    });

    group('updateUser', () {
      test('should call API updateUser with converted user', () async {
        final user = FHCUser(
          id: 'user-456',
          name: 'Updated User',
          email: 'updated@example.com',
          phone: '+9876543210',
        );

        when(mockApi.updateUser(user: anyNamed('user'))).thenAnswer((_) async {});

        await implementation.updateUser(user: user);

        verify(mockApi.updateUser(user: user.toMessage())).called(1);
      });
    });
  });
}
