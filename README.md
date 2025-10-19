# myapp

A new Flutter project.

## Getting Started

# Blood Collector App

A Flutter application for blood donation management built with clean architecture principles.

## Features

- **Authentication System**
  - User registration with comprehensive form validation
  - Login functionality
  - Secure password handling
  - Profile image and document uploads

- **File Upload System**
  - Single and multiple image uploads
  - Document upload support (certificates, identity proofs)
  - Camera and gallery integration
  - File validation and error handling

- **Modern UI/UX**
  - Uber-inspired design language
  - Responsive layout
  - Dark/Light theme support
  - Custom components and animations

## Architecture

The project follows Clean Architecture principles with clear separation of concerns:

```
lib/
├── core/
│   ├── di/                    # Dependency injection
│   ├── routes/                # App routing
│   ├── style/                 # Text styles
│   ├── theme/                 # App themes and colors
│   └── utils/                 # Utility functions
├── data/
│   ├── datasources/           # Remote and local data sources
│   └── repositories/          # Repository implementations
├── domain/
│   ├── entities/              # Business entities
│   ├── models/                # Data models
│   ├── repositories/          # Repository interfaces
│   └── usecases/              # Business logic use cases
└── presentation/
    ├── components/             # Reusable UI components
    ├── controllers/            # State management (GetX)
    └── pages/                  # App screens
```

## Getting Started

### Prerequisites

- Flutter SDK (3.9.0 or higher)
- Dart SDK
- Android Studio / VS Code
- Git

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd blood_collector_app
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## Dependencies

### Core Dependencies
- **get**: State management and navigation
- **dio**: HTTP client for API calls
- **shared_preferences**: Local data storage

### File Handling
- **image_picker**: Camera and gallery access
- **file_picker**: Document selection
- **path_provider**: File system access

### UI Components
- **cached_network_image**: Image caching and loading
- **lottie**: Animation support
- **fluttertoast**: Toast notifications

## Project Structure

### Authentication Flow
1. **Splash Screen**: App initialization and auth check
2. **Login Page**: User authentication
3. **Signup Page**: New user registration with file uploads
4. **Home Page**: Main dashboard

### File Upload Features
- Profile picture upload
- Certificate/document upload
- Identity proof upload
- Person image upload
- Multiple file selection support

### Custom Components
- **CustomTextField**: Enhanced text input with validation
- **CustomFileUpload**: File and image upload widget
- **WideButton**: Styled action buttons

## Configuration

### Backend Integration
Update the API endpoints in:
- `lib/data/datasources/auth_remote_datasource.dart`
- `lib/data/datasources/file_remote_datasource.dart`

### Theme Customization
Modify colors and styles in:
- `lib/core/theme/app_colors.dart`
- `lib/core/style/text_style.dart`

## Development

### Adding New Features
1. Create entity in `domain/entities/`
2. Create model in `domain/models/`
3. Define repository interface in `domain/repositories/`
4. Implement repository in `data/repositories/`
5. Create use case in `domain/usecases/`
6. Add controller in `presentation/controllers/`
7. Create UI components in `presentation/components/`
8. Build pages in `presentation/pages/`

### Code Style
- Follow Flutter/Dart conventions
- Use meaningful variable and function names
- Add proper documentation
- Maintain clean architecture principles

## Testing

Run tests with:
```bash
flutter test
```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support and questions, please open an issue in the repository.
