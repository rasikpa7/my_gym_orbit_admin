# Gym Orbit Admin

A comprehensive Flutter-based gym management dashboard application designed specifically for **Gym Owners** and **Trainers**. This app provides administrative control, analytics, and management capabilities for gym operations.

## Features

### 🏋️ Core Features
- **Multi-role Authentication**: Separate login flows for owners vs trainers
- **Real-time Dashboard**: Live attendance, revenue, member count analytics
- **Member Management**: Complete member directory with profiles and membership tracking
- **Attendance Management**: Real-time check-ins/check-outs with multiple methods
- **Financial Management**: Revenue tracking, payment processing, and expense management
- **Trainer & Staff Management**: Staff profiles, scheduling, and performance tracking
- **Equipment Management**: Inventory tracking and maintenance scheduling
- **Reports & Analytics**: Comprehensive reporting with data export capabilities

### 🎯 Target Users
- **Gym Owners**: Full administrative access to their gym(s)
- **Trainers**: Limited access to member management and class scheduling
- **Multi-gym Support**: Owners can manage multiple gym locations

## Architecture

This project follows **Clean Architecture** principles with clear separation of concerns:

```
lib/
├── core/                    # Core functionality
│   ├── constants/          # App constants and configuration
│   ├── di/                 # Dependency injection setup
│   ├── errors/             # Error handling (failures & exceptions)
│   ├── network/            # Network configuration
│   ├── theme/              # App theming
│   └── utils/              # Utility functions
├── features/               # Feature modules
│   ├── auth/               # Authentication feature
│   ├── dashboard/          # Dashboard feature
│   ├── members/            # Member management
│   ├── attendance/         # Attendance tracking
│   ├── financial/          # Financial management
│   ├── trainers/           # Trainer management
│   ├── equipment/          # Equipment management
│   └── reports/            # Reports and analytics
└── shared/                 # Shared components
    ├── models/             # Data models
    ├── services/           # Shared services
    └── widgets/            # Reusable widgets
```

## Tech Stack

### 🛠️ Core Technologies
- **Flutter**: Cross-platform mobile development
- **Dart**: Programming language
- **Firebase**: Backend services (Auth, Firestore, Storage, Analytics)
- **BLoC**: State management pattern
- **GetIt**: Dependency injection
- **Injectable**: Code generation for DI

### 📱 UI/UX
- **Material Design 3**: Modern UI components
- **Custom Theme**: Professional gym-focused design
- **Responsive Layout**: Optimized for tablets and phones
- **Dark/Light Theme**: Theme switching capability

### 🔧 Development Tools
- **Build Runner**: Code generation
- **JSON Serializable**: Model serialization
- **Flutter Lints**: Code quality and style

## Getting Started

### Prerequisites
- Flutter SDK (3.9.2 or higher)
- Dart SDK
- Firebase project setup
- Android Studio / VS Code
- iOS Simulator / Android Emulator

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd gym_orbit_admin
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate code**
   ```bash
   flutter packages pub run build_runner build
   ```

4. **Firebase Setup**
   - Create a Firebase project
   - Enable Authentication, Firestore, and Storage
   - Download and add configuration files:
     - `google-services.json` for Android
     - `GoogleService-Info.plist` for iOS

5. **Run the app**
   ```bash
   flutter run
   ```

## Project Structure

### 🏗️ Clean Architecture Layers

#### Domain Layer
- **Entities**: Core business objects
- **Repositories**: Abstract interfaces for data access
- **Use Cases**: Business logic implementation

#### Data Layer
- **Data Sources**: Remote and local data sources
- **Models**: Data transfer objects
- **Repository Implementations**: Concrete implementations

#### Presentation Layer
- **BLoC**: State management
- **Pages**: UI screens
- **Widgets**: Reusable UI components

### 🔐 Authentication Flow
1. **Login/Register**: Email and password authentication
2. **Role-based Access**: Different permissions for owners vs trainers
3. **Multi-gym Support**: Owners can switch between gym locations
4. **Session Management**: Automatic token refresh and logout

### 📊 Dashboard Features
- **Real-time Metrics**: Live attendance and revenue data
- **Quick Actions**: Fast access to common tasks
- **Interactive Charts**: Visual data representation
- **Notifications**: System alerts and updates

## Development Guidelines

### 🎯 Code Standards
- Follow Flutter/Dart best practices
- Use meaningful variable and function names
- Implement proper error handling
- Write comprehensive tests
- Document complex business logic

### 🔄 State Management
- Use BLoC pattern for state management
- Keep business logic in use cases
- Separate UI logic from business logic
- Handle loading, success, and error states

### 🎨 UI/UX Guidelines
- Follow Material Design principles
- Ensure accessibility compliance
- Test on multiple screen sizes
- Maintain consistent spacing and typography

## Future Enhancements

### 🚀 Planned Features
- **Advanced Analytics**: Machine learning insights
- **Mobile Payments**: Integrated payment processing
- **Social Features**: Member community and challenges
- **IoT Integration**: Smart equipment connectivity
- **Multi-language Support**: Internationalization
- **Offline Mode**: Enhanced offline capabilities

### 📈 Scalability
- **Microservices**: Backend service separation
- **Caching**: Advanced caching strategies
- **CDN**: Content delivery optimization
- **Monitoring**: Performance and error tracking

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests for new functionality
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support and questions:
- Create an issue in the repository
- Contact the development team
- Check the documentation

---

**Built with ❤️ for gym owners and trainers worldwide**