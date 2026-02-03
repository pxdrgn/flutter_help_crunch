import 'package:flutter_help_crunch/flutter_help_crunch.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('FHCConfiguration', () {
    test('should create instance with required fields', () {
      final config = FHCConfiguration(
        organization: 'test-org',
        applicationId: 123,
        applicationSecret: 'test-secret',
      );

      expect(config.organization, 'test-org');
      expect(config.applicationId, 123);
      expect(config.applicationSecret, 'test-secret');
    });

    test('should convert to message correctly', () {
      final config = FHCConfiguration(
        organization: 'test-org',
        applicationId: 123,
        applicationSecret: 'test-secret',
      );

      final message = config.toMessage();

      expect(message.organization, 'test-org');
      expect(message.applicationId, 123);
      expect(message.applicationSecret, 'test-secret');
    });
  });

  group('FHCUser', () {
    test('should create instance with required id only', () {
      final user = FHCUser(id: 'user-123');

      expect(user.id, 'user-123');
      expect(user.name, isNull);
      expect(user.email, isNull);
      expect(user.phone, isNull);
    });

    test('should create instance with all fields', () {
      final user = FHCUser(
        id: 'user-123',
        name: 'Test User',
        email: 'test@example.com',
        phone: '+1234567890',
      );

      expect(user.id, 'user-123');
      expect(user.name, 'Test User');
      expect(user.email, 'test@example.com');
      expect(user.phone, '+1234567890');
    });

    test('should convert to message correctly with all fields', () {
      final user = FHCUser(
        id: 'user-123',
        name: 'Test User',
        email: 'test@example.com',
        phone: '+1234567890',
      );

      final message = user.toMessage();

      expect(message.id, 'user-123');
      expect(message.name, 'Test User');
      expect(message.email, 'test@example.com');
      expect(message.phone, '+1234567890');
    });

    test('should convert to message correctly with only id', () {
      final user = FHCUser(id: 'user-123');

      final message = user.toMessage();

      expect(message.id, 'user-123');
      expect(message.name, isNull);
      expect(message.email, isNull);
      expect(message.phone, isNull);
    });
  });

  group('FHCBrandingType', () {
    test('should have light and dark values', () {
      expect(FHCBrandingType.values.length, 2);
      expect(FHCBrandingType.values.contains(FHCBrandingType.light), isTrue);
      expect(FHCBrandingType.values.contains(FHCBrandingType.dark), isTrue);
    });
  });

  group('FHCAvatarTheme', () {
    test('should create with default values', () {
      final theme = FHCAvatarTheme();

      expect(theme.useDefaultAvatarColors, isTrue);
      expect(theme.placeholderBackgroundColor, isNull);
      expect(theme.placeholderTextColor, isNull);
    });

    test('should create with custom values', () {
      final theme = FHCAvatarTheme(
        useDefaultAvatarColors: false,
        placeholderBackgroundColor: 0xFF000000,
        placeholderTextColor: 0xFFFFFFFF,
      );

      expect(theme.useDefaultAvatarColors, isFalse);
      expect(theme.placeholderBackgroundColor, 0xFF000000);
      expect(theme.placeholderTextColor, 0xFFFFFFFF);
    });

    test('should convert to message correctly', () {
      final theme = FHCAvatarTheme(
        useDefaultAvatarColors: false,
        placeholderBackgroundColor: 0xFF000000,
        placeholderTextColor: 0xFFFFFFFF,
      );

      final message = theme.toMessage();

      expect(message.useDefaultAvatarColors, isFalse);
      expect(message.placeholderBackgroundColor, 0xFF000000);
      expect(message.placeholderTextColor, 0xFFFFFFFF);
    });
  });

  group('FHCMessageAreaTheme', () {
    test('should create with null values by default', () {
      final theme = FHCMessageAreaTheme();

      expect(theme.backgroundColor, isNull);
      expect(theme.inputOutlineColor, isNull);
      expect(theme.inputFieldTextColor, isNull);
      expect(theme.inputFieldTextHintColor, isNull);
      expect(theme.messageMenuBackgroundColor, isNull);
      expect(theme.messageMenuTextColor, isNull);
      expect(theme.messageMenuSummaryTextColor, isNull);
      expect(theme.messageMenuIconColor, isNull);
    });

    test('should create with custom values', () {
      final theme = FHCMessageAreaTheme(
        backgroundColor: 0xFF121212,
        inputOutlineColor: 0xFF3A3A3C,
        inputFieldTextColor: 0xFFFFFFFF,
        inputFieldTextHintColor: 0xFF8E8E93,
        messageMenuBackgroundColor: 0xFF3A3A3C,
        messageMenuTextColor: 0xFFFFFFFF,
        messageMenuSummaryTextColor: 0xFFFFFFFF,
        messageMenuIconColor: 0xFFFFFFFF,
      );

      expect(theme.backgroundColor, 0xFF121212);
      expect(theme.inputOutlineColor, 0xFF3A3A3C);
      expect(theme.inputFieldTextColor, 0xFFFFFFFF);
      expect(theme.inputFieldTextHintColor, 0xFF8E8E93);
      expect(theme.messageMenuBackgroundColor, 0xFF3A3A3C);
      expect(theme.messageMenuTextColor, 0xFFFFFFFF);
      expect(theme.messageMenuSummaryTextColor, 0xFFFFFFFF);
      expect(theme.messageMenuIconColor, 0xFFFFFFFF);
    });
  });

  group('FHCChatAreaTheme', () {
    test('should create with default branding type', () {
      final theme = FHCChatAreaTheme();

      expect(theme.brandingType, FHCBrandingType.light);
    });

    test('should create with dark branding type', () {
      final theme = FHCChatAreaTheme(
        brandingType: FHCBrandingType.dark,
      );

      expect(theme.brandingType, FHCBrandingType.dark);
    });

    test('should convert to message with correct branding type', () {
      final lightTheme = FHCChatAreaTheme(brandingType: FHCBrandingType.light);
      final darkTheme = FHCChatAreaTheme(brandingType: FHCBrandingType.dark);

      expect(lightTheme.toMessage().brandingType.toString(), 'BrandingTypeMessage.light');
      expect(darkTheme.toMessage().brandingType.toString(), 'BrandingTypeMessage.dark');
    });
  });

  group('FHCPreChatTheme', () {
    test('should create as const with all fields', () {
      const theme = FHCPreChatTheme(
        inputFieldTextColor: 0xFFFFFFFF,
        inputFieldTextHintColor: 0xFF8E8E93,
        backgroundColor: 0xFF121212,
        messageBackgroundColor: 0xFFFFA635,
        messageTextColor: 0xFFFFFFFF,
      );

      expect(theme.inputFieldTextColor, 0xFFFFFFFF);
      expect(theme.inputFieldTextHintColor, 0xFF8E8E93);
      expect(theme.backgroundColor, 0xFF121212);
      expect(theme.messageBackgroundColor, 0xFFFFA635);
      expect(theme.messageTextColor, 0xFFFFFFFF);
    });
  });

  group('FHCToolbarAreaTheme', () {
    test('should create as const with all fields', () {
      const theme = FHCToolbarAreaTheme(
        backgroundColor: 0xFF3A3A3C,
        statusBarColor: 0xFF3A3A3C,
        outlineColor: 0xFF3A3A3C,
        agentsTextColor: 0xFFFFFFFF,
      );

      expect(theme.backgroundColor, 0xFF3A3A3C);
      expect(theme.statusBarColor, 0xFF3A3A3C);
      expect(theme.outlineColor, 0xFF3A3A3C);
      expect(theme.agentsTextColor, 0xFFFFFFFF);
    });
  });

  group('FHCTheme', () {
    test('should create as const with all sub-themes', () {
      const toolbarTheme = FHCToolbarAreaTheme(
        backgroundColor: 0xFF3A3A3C,
        agentsTextColor: 0xFFFFFFFF,
      );
      
      const theme = FHCTheme(
        primaryColor: 0xFFFFA635,
        toolbarAreaTheme: toolbarTheme,
      );

      expect(theme.primaryColor, 0xFFFFA635);
      expect(theme.toolbarAreaTheme, isNotNull);
      expect(theme.toolbarAreaTheme!.backgroundColor, 0xFF3A3A3C);
    });

    test('should convert to message with all fields', () {
      final avatarTheme = FHCAvatarTheme(
        useDefaultAvatarColors: true,
        placeholderBackgroundColor: 0xFF3DCB79,
      );
      
      final messageAreaTheme = FHCMessageAreaTheme(
        backgroundColor: 0xFF3A3A3C,
      );
      
      final chatAreaTheme = FHCChatAreaTheme(
        brandingType: FHCBrandingType.dark,
        backgroundColor: 0xFF121212,
      );
      
      const toolbarTheme = FHCToolbarAreaTheme(
        backgroundColor: 0xFF3A3A3C,
      );
      
      const preChatTheme = FHCPreChatTheme(
        backgroundColor: 0xFFFFA635,
      );
      
      final theme = FHCTheme(
        primaryColor: 0xFFFFA635,
        toolbarAreaTheme: toolbarTheme,
        chatAreaTheme: chatAreaTheme,
        messageAreaTheme: messageAreaTheme,
        preChatTheme: preChatTheme,
        avatarTheme: avatarTheme,
      );

      final message = theme.toMessage();

      expect(message.primaryColor, 0xFFFFA635);
      expect(message.toolbarAreaTheme, isNotNull);
      expect(message.chatAreaTheme, isNotNull);
      expect(message.messageAreaTheme, isNotNull);
      expect(message.preChatTheme, isNotNull);
      expect(message.avatarTheme, isNotNull);
    });

    test('should convert to message with null optional themes', () {
      const theme = FHCTheme(primaryColor: 0xFFFFA635);

      final message = theme.toMessage();

      expect(message.primaryColor, 0xFFFFA635);
      expect(message.toolbarAreaTheme, isNull);
      expect(message.chatAreaTheme, isNull);
      expect(message.messageAreaTheme, isNull);
      expect(message.preChatTheme, isNull);
      expect(message.avatarTheme, isNull);
    });
  });
}
