# CreatorFlow

## Overview

CreatorFlow is a Flutter application that helps brands discover creators, manage creator bookings, and track project progress through a dynamic timeline system.

The application is built using Clean Architecture principles with Riverpod for state management, Dio for API integration, and SharedPreferences for local caching.

---

## Features

### Authentication

* Login Screen
* OTP-based login flow UI

### Creator Management

* Creator Listing
* Search Creators
* Category Filter
* Creator Details Screen
* Creator Booking Flow

### Project Management

* Project Summary
* Ongoing Projects Dashboard
* Dynamic Project Timeline Tracking

### Technical Features

* Pagination
* Pull To Refresh
* Loading States
* Error Handling
* Offline Data Caching
* Dark Mode Support
* Responsive UI
* Null Safety

---

## Architecture

The application follows Clean Architecture.

```text
Presentation Layer
        ↓
Riverpod State Management
        ↓
Repository Layer
        ↓
Datasource Layer
        ↓
API / Local Storage
```

### Layers

#### Presentation Layer

* Screens
* Widgets
* Providers
* State Management

#### Domain Layer

* Entities
* Repository Contracts
* Business Logic

#### Data Layer

* Repository Implementations
* Remote Datasources
* Local Datasources

---

## Tech Stack

* Flutter 3.x
* Dart
* Riverpod
* Dio
* SharedPreferences
* Cached Network Image
* Clean Architecture

---

## Folder Structure

```text
lib/
│
├── core/
│   ├── theme/
│
├── features/
│   ├── auth/
│   │
│   ├── creators/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   └── project/
│       ├── data/
│       ├── domain/
│       └── presentation/
│
└── main.dart
```

---

## State Management

Riverpod is used for:

* Creator List Management
* Search
* Pagination
* Loading States
* Error Handling
* Theme Management

---

## Pagination

Infinite scrolling is implemented for creator listing.

Features:

* Initial Page Loading
* Load More on Scroll
* End of Data Detection
* Loading Indicators

---

## Offline Caching

SharedPreferences is used to cache application data locally.

Benefits:

* Faster loading
* Reduced network dependency
* Improved user experience

---

## API Integration

Dio is configured for API communication.

Example:

```dart
final dio = Dio();

final response = await dio.get(
  'https://api.example.com/creators',
);
```

For this assignment, mock API responses are used to simulate backend integration and pagination.

---

## Project Timeline Stages

The application supports dynamic project tracking with the following stages:

1. Payment Successful
2. Project Assigned
3. Script Uploaded
4. Script Approved
5. Raw Video Uploaded
6. Raw Video Approved
7. Final Delivery

Timeline progress updates dynamically based on the current project stage.

---

## How To Run

### Install Dependencies

```bash
flutter pub get
```

### Run Application

```bash
flutter run
```

### Analyze Project

```bash
flutter analyze
```

### Build APK

```bash
flutter build apk --release
```

APK Location:

```text
build/app/outputs/flutter-apk/app-release.apk
```

---

## Screenshots

### Login Screen
<p align="center">
  <img src="screenshots/login_Screen.png" width="280">
</p>

### Home Screen
<p align="center">
  <img src="screenshots/home_screen.png" width="280">
</p>

### Creator List
<p align="center">
  <img src="screenshots/creator_listing.png" width="280">
</p>

### Creator Details
<p align="center">
  <img src="screenshots/creator_details.png" width="280">
</p>

### Creator Booking
<p align="center">
  <img src="screenshots/book_creator.png" width="280">
</p>

### Project Summary
<p align="center">
  <img src="screenshots/project_summary.png" width="280">
</p>

### Project Timeline
<p align="center">
  <img src="screenshots/project_timeline.png" width="280">
</p>

### My Projects
<p align="center">
  <img src="screenshots/my_projects.png" width="280">
</p>

### Architecture Diagram
<p align="center">
  <img src="screenshots/creatorflow_architecture.png" width="700">
</p>

---

## Future Improvements

* Firebase Authentication
* Real Backend Integration
* Push Notifications
* Advanced Analytics Dashboard
* Creator Reviews & Ratings
* Real-Time Project Updates

---

## Author

Purnima Hanchinal

Flutter Developer
