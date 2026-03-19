# Theme Configuration Guide

## Overview
The app now uses a centralized theme configuration system located in `lib/theme/app_theme_config.dart`. This file contains all theme colors, styles, and configurations for both light and dark modes.

## Features

### ✅ **System Theme Support**
- Automatically follows device dark/light mode settings
- Real-time theme switching when device theme changes
- User can override system theme with manual selection

### ✅ **Three Theme Options**
1. **System** - Follows device theme settings (default)
2. **Light** - Forces light mode regardless of device settings
3. **Dark** - Forces dark mode regardless of device settings

## How to Edit Themes

### 1. Basic Colors
All colors are defined as static constants at the top of `AppThemeConfig` class:

```dart
// Light Theme Colors
static const Color _lightBackground = Colors.white;
static const Color _lightSurface = Colors.white;
static const Color _lightAppBar = Colors.white;

// Dark Theme Colors  
static const Color _darkBackground = Color(0xFF181A1F);
static const Color _darkSurface = Color(0xFF1E1E1E);
static const Color _darkAppBar = Color(0xFF1E1E1E);
```

### 2. Typography
Text styles are centralized for consistency:

```dart
static const TextStyle _appBarTitle = TextStyle(
  fontSize: 20,
  fontWeight: FontWeight.bold,
);

static const TextStyle _dialogTitle = TextStyle(
  fontSize: 18,
  fontWeight: FontWeight.bold,
);
```

### 3. Common Properties
Border radius, spacing, and other common properties are defined once:

```dart
static final BorderRadius _inputBorderRadius = BorderRadius.circular(18);
static final EdgeInsets _inputPadding = EdgeInsets.symmetric(horizontal: 20, vertical: 17);
```

## Usage in Code

### Basic Theme Access
```dart
// Standard Flutter theme usage
Theme.of(context).scaffoldBackgroundColor
Theme.of(context).textTheme.titleLarge
Theme.of(context).iconTheme.color
```

### Custom Theme Extensions
The app provides custom color extensions for specific use cases:

```dart
// Custom colors available through extension
Theme.of(context).backgroundCardColor
Theme.of(context).searchBackgroundColor
Theme.of(context).textColor
Theme.of(context).shadowColor
Theme.of(context).inviteFriendsBackground
Theme.of(context).messageBubbleColor
Theme.of(context).logoutButtonColor
Theme.of(context).textButtonColor
```

### Theme Provider Methods
```dart
// Get current theme state
Provider.of<ThemeProvider>(context).isDarkMode
Provider.of<ThemeProvider>(context).useSystemTheme
Provider.of<ThemeProvider>(context).themeMode

// Set theme programmatically
Provider.of<ThemeProvider>(context, listen: false).setSystemTheme(true);
Provider.of<ThemeProvider>(context, listen: false).setTheme(false); // Light
Provider.of<ThemeProvider>(context, listen: false).setTheme(true);  // Dark
```

## File Structure

```
lib/theme/
├── app_theme_config.dart     # Centralized theme configuration (EDIT THIS)
├── theme_provider.dart       # Theme state management and system theme support
├── assets_icons.dart         # Icon assets
├── assets_image.dart         # Image assets
└── THEME_GUIDE.md           # This documentation
```

## Making Changes

1. **Edit Colors**: Modify color constants in `app_theme_config.dart`
2. **Edit Typography**: Update text style constants in `app_theme_config.dart`
3. **Edit Spacing**: Modify padding, margin, and border radius constants
4. **Add New Colors**: Add new color constants and use them in the theme data

## System Theme Behavior

### Default Behavior
- App starts in "System" mode
- Automatically follows device dark/light mode
- Real-time updates when device theme changes

### User Override
- When user selects "Light" or "Dark", system theme is disabled
- App maintains user selection until changed
- User can return to "System" mode at any time

### Persistence
- Theme preferences are saved using SharedPreferences
- Settings persist across app restarts
- System theme preference is remembered

## Benefits

- ✅ **Single Source of Truth**: All theme data in one file
- ✅ **Easy Maintenance**: Edit colors once, apply everywhere
- ✅ **System Integration**: Automatically follows device theme
- ✅ **User Control**: Users can override system settings
- ✅ **Consistency**: Centralized styling ensures consistency
- ✅ **Type Safety**: All colors are typed and checked at compile time
- ✅ **Real-time Updates**: System theme changes apply immediately

## Example: Changing Primary Color

To change the primary blue color throughout the app:

1. Find `_primaryBlue` in `app_theme_config.dart`
2. Change the color value:
   ```dart
   static const Color _primaryBlue = Color(0xFFYOUR_NEW_COLOR);
   ```
3. The change will apply to all light and dark themes automatically

## Example: Adding a New Custom Color

1. Add color constants:
   ```dart
   static const Color _lightNewColor = Color(0xFF...);
   static const Color _darkNewColor = Color(0xFF...);
   ```

2. Add to the extension:
   ```dart
   Color get newColor => brightness == Brightness.dark
       ? _darkNewColor
       : _lightNewColor;
   ```

3. Use in your widgets:
   ```dart
   Container(color: Theme.of(context).newColor)
   ```

## Theme Selector UI

The settings screen includes a dropdown selector with:
- **System** icon + "System" text
- **Light** icon + "Light" text  
- **Dark** icon + "Dark" text

This provides an intuitive interface for users to control theme behavior.
