# Dating App – Flutter Home Screen Assignment

A Flutter-based dating application UI built as a home screen assignment. The app includes swipeable profile cards, expandable profile details, compliments, notifications, chat functionality, and event navigation.

## 📱 Screenshots

### Home Screen
![Home Screen](screenshots/Home_Page.jpeg)

### Chat Screens
| Chats | Chat Details |
|---|---|
| ![Chats](screenshots/Chats_page.jpeg) | ![Chat Details](screenshots/Chat_details_page.jpeg) |

### Events
| Events | Event Details |
|---|---|
| ![Events](screenshots/Events_page.jpeg) | ![Event Page](screenshots/Event_Page2.jpeg) |

### User Likes
![User Likes](screenshots/User_likes_Page.jpeg)

## ✨ Features

- **Home Screen:** Swipeable profile cards with profile information.
- **Profile Details:** Expandable profile detail view.
- **Compliments:** Bottom sheet with compliment suggestions and a dedicated Compliment Ideas page.
- **Notifications:** Notifications screen with navigation.
- **Chat:** Chat list and individual chat detail screens.
- **Events:** Events screen with navigation.
- **Bottom Navigation:** Home, Date Now, Admirers, Chat, and Events.
- **Pull to Refresh:** Refresh profile data from the API.
- **Loading & Error States:** Shimmer loading UI and retry functionality.

## 🛠️ Tech Stack

- **Framework:** Flutter
- **Language:** Dart
- **State Management:** Flutter Bloc
- **Architecture:** Clean Architecture with MVVM-style separation
- **Networking:** Dio
- **API:** Random User API
- **Dependency Injection:** Project dependency injection setup

## 🏗️ Architecture

The project follows Clean Architecture principles with Bloc acting as the state management and ViewModel layer.

```text
lib/
├── core/
│   ├── colors/
│   ├── theme/
│   ├── network/
│   ├── di/
│   └── widgets/
│
├── data/
│   ├── models/
│   ├── datasources/
│   └── repositories/
│
├── domain/
│   ├── entities/
│   ├── repositories/
│   └── usecases/
│
└── presentation/
    ├── bloc/
    │   └── home/
    ├── screens/
    └── widgets/
```

### Data Flow

```text
UI
 ↓
HomeBloc
 ↓
GetUsersUseCase
 ↓
UserRepository
 ↓
RemoteDataSource
 ↓
Dio
 ↓
Random User API
```

The presentation layer communicates with the domain layer rather than directly accessing API or JSON implementation details.

## 🌐 API Integration

Profile data is fetched from:

https://randomuser.me/api/?results=20

The application uses the Random User API to retrieve profile information, including:

- Name and age
- Gender
- Location
- Profile photos
- Email and phone number

Dating-specific display information, such as match percentage, trust percentage, reply time, profession, relationship goal, and distance, is deterministically derived from each user's stable ID.

This ensures consistent display values across rebuilds.

## 🚀 Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or VS Code
- Android Emulator or physical device

### Installation

**1. Clone the repository**

```bash
git clone https://github.com/Jaysh31/dating-app-assignment.git
```

**2. Navigate to the project directory**

```bash
cd dating-app-assignment
```

**3. Install dependencies**

```bash
flutter pub get
```

**4. Run the application**

```bash
flutter run
```

## 📦 Build APK

To generate a release APK:

```bash
flutter build apk --release
```

APK output:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## 🧪 Run Tests

```bash
flutter test
```

## 👨‍💻 Developer

**Jayesh Wakle**

- GitHub: https://github.com/Jaysh31

---

*Built with Flutter and Dart.*
