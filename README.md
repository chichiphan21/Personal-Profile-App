# Personal Profile App
Phan Thi Chi - 22GIT.


Uploading in4.mov…


A Flutter application showcasing personal information, skills, and social links with responsive layout and dark mode support.

## Features

- **Responsive Layout**: Adapts to different screen sizes (mobile and tablet/desktop)
- **Dark Mode Toggle**: Switch between light and dark themes
- **Profile Header**: Display profile picture, name, title, and bio using `CircleAvatar`
- **Personal Information**: Show contact details using `ListTile` widgets
- **Skills Section**: Visual representation of skills with progress indicators
- **Social Links**: Connect to various social platforms with interactive cards
- **Clean UI**: Material Design 3 with cards and smooth animations

## Technical Components Used

- `Column`: Main layout structure
- `ListTile`: Display contact information and social links
- `CircleAvatar`: Profile picture and social media icons
- `Card`: Group related information with elevation
- Responsive design based on screen width
- Theme management for dark mode

## Getting Started

### Prerequisites

- Flutter SDK (>=3.0.0)
- Dart SDK
- Android Studio / Xcode (for mobile development)
- VS Code or Android Studio with Flutter plugins

### Installation

1. Navigate to the project directory:
```bash
cd "Personal Profile App"
```

2. Get dependencies:
```bash
flutter pub get
```

3. Create assets directory for images (optional):
```bash
mkdir -p assets/images
```

4. Run the app:
```bash
flutter run
```

## Customization

### Update Personal Information

Edit the following files to customize with your information:

1. **Profile Header** (`lib/widgets/profile_header.dart`):
   - Change name and title
   - Update bio text
   - Add profile image by replacing the Icon with `Image.asset()`

2. **Info Section** (`lib/widgets/info_section.dart`):
   - Update email, phone, location, and experience

3. **Skills Section** (`lib/widgets/skills_section.dart`):
   - Add or remove skills
   - Adjust skill levels (0.0 to 1.0)
   - Change icons

4. **Social Links** (`lib/widgets/social_links_section.dart`):
   - Update usernames and links
   - Add navigation to actual social media profiles

### Add Profile Picture

1. Add your image to `assets/images/profile.png`
2. Update `pubspec.yaml` if needed
3. Replace the Icon in `profile_header.dart`:

```dart
CircleAvatar(
  radius: isWideScreen ? 80 : 60,
  backgroundImage: AssetImage('assets/images/profile.png'),
)
```

## Project Structure

```
lib/
├── main.dart                          # App entry point with theme management
├── screens/
│   └── profile_screen.dart            # Main profile screen
└── widgets/
    ├── profile_header.dart            # Profile picture, name, and bio
    ├── info_section.dart              # Personal information
    ├── skills_section.dart            # Skills with progress bars
    └── social_links_section.dart      # Social media links
```

## Learning Outcomes

- ✅ Understanding Flutter layout widgets (`Column`, `Row`, `Card`)
- ✅ Working with `ListTile` for list items
- ✅ Using `CircleAvatar` for profile images
- ✅ Implementing responsive design with `MediaQuery`
- ✅ Managing app theme and dark mode
- ✅ Creating reusable widget components
- ✅ Material Design 3 principles

## Screenshots

The app includes:
- Light and dark mode support
- Responsive layout for different screen sizes
- Clean and modern UI design
- Interactive elements

## License

This project is created for educational purposes.
