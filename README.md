# MALAEB ⚽
### Football Pitch Discovery & Booking App

MALAEB is a Flutter application for discovering indoor and outdoor football pitches, exploring featured offers, viewing pitch schedules, and booking a selected time slot with cash payment at the venue.

This repository contains the Flutter client application. Its code is organized by feature and follows Clean Architecture principles, with REST API integration for the main account, pitch discovery, booking, and player-profile flows.

---

## Contents

- [Overview](#overview)
- [Features](#features)
- [Application Routes](#application-routes)
- [Architecture](#architecture)
- [Technology Stack](#technology-stack)
- [Backend and API](#backend-and-api)
- [Localization](#localization)
- [Design System and Assets](#design-system-and-assets)
- [Project Structure](#project-structure)
- [Getting Started](#getting-started)
- [Configuration](#configuration)
- [Implementation Status](#implementation-status)
- [Development Commands](#development-commands)
- [Project Reference](#project-reference)

---

## Overview

| Item | Details |
|---|---|
| App name | MALAEB |
| App type | Football pitch discovery and booking |
| Framework | Flutter |
| UI design baseline | 390 × 884 logical pixels |
| Pitch categories | Outdoor and Indoor |
| Integrated payment method | Cash at venue |
| API base URL | `https://malaeb-api.malaeb-api.workers.dev/api/v1` |
| Default theme | Dark theme |
| Supported locales | English and Arabic |
| App version in pubspec | 1.0.0+1 |

The intended player journey is:

1. Launch the app and resolve the startup destination.
2. Complete onboarding or sign in/create an account.
3. Browse featured offers and indoor/outdoor pitches.
4. Open a pitch using its ID and review its details and available schedule.
5. Select a date and time slot, then submit a booking.
6. Review the booking confirmation and access profile information.

---

## Features

### Splash and Onboarding

- Splash flow checks the locally saved onboarding-completion state and authentication token.
- The startup destination is resolved through a dedicated use case.
- Onboarding completion is persisted locally using Flutter Secure Storage.

### Authentication

- Account registration using full name, phone number, and password.
- Sign in using phone number and password.
- Sign-out request through the authentication flow.
- Authentication token stored through the local auth data source backed by Flutter Secure Storage.
- The saved token is loaded during dependency initialization and applied to the shared API client.
- Centralized API error handling and debug-only request/response logging.

### Home and Pitch Discovery

- Featured offers retrieved from the backend.
- Pitch browsing filtered by category: Outdoor and Indoor.
- Pitch cards display information returned by the API, including hourly pricing.
- Pitch details navigation passes the selected pitch ID.
- Loading shimmer and empty-state widgets are included.

### Pitch Details and Booking

- Fetch pitch details by pitch ID.
- Display pitch information, photos, location, schedules, and time slots supported by the API response models.
- Select a date and available time slot.
- Create a booking by sending the pitch ID, date, selected slot time, and payment method.
- The Flutter client currently defaults to `cash` as the payment method (cash at the venue).
- Booking confirmation UI displays the booking information returned from the booking flow.

### Player Profile

- Retrieve the current player's profile through the API.
- Display player identity, profile statistics, and upcoming booking information when available in the response.
- Dedicated loading and error presentation states.

### Chat

- Chat interface includes a conversation header, message list, message bubbles, and message composer.
- The current app router wires the Chat feature to a local mock data source.
- Mock messages are held in memory; the current chat flow is not connected to a remote messaging service.

---

## Application Routes

Navigation is configured centrally with GoRouter in `lib/core/routing/app_router.dart`.

| Route | Screen / purpose | Current status |
|---|---|---|
| `/` | Splash | Startup destination resolution |
| `/onboard` | Onboarding | Implemented |
| `/register` | Create account | API-connected |
| `/login` | Sign in | API-connected |
| `/home` | Home | Offers, pitch browsing, and bottom navigation |
| `/pitch-details/:pitchId` | Pitch details | API-connected using the route pitch ID |
| `/chat` | Chat | Local mock conversation |
| `/profile` | Player profile | API-connected |
| `/forgot-password` | Forgot password | Pending placeholder route |
| `/book-deal` | Book deal | Pending placeholder route |
| `/booking-checkout` | Booking checkout | Pending placeholder route |

---

## Architecture

The codebase uses a feature-first structure inspired by Clean Architecture.

Each feature is divided into three main layers:

### Data

- Local and remote data sources.
- API request/response models and serialization.
- Repository implementations that connect data sources to domain contracts.

### Domain

- Entities representing app concepts.
- Repository contracts.
- Use cases representing application operations.
- Kept independent from UI and concrete network/storage implementations.

### Presentation

- Views and feature-specific widgets.
- Bloc/Cubit state management.
- Displays state and forwards user actions to the domain layer.

### Dependency direction

- Presentation depends on Domain use cases.
- Data implements repository contracts defined in Domain.
- Domain does not depend on Flutter UI or concrete Data implementations.
- Shared infrastructure and reusable app-wide resources live in `core/`.

### State management and dependency injection

- flutter_bloc is used for Bloc/Cubit state management.
- GetIt provides dependency lookup.
- Injectable annotations and generated registration configure dependencies.
- The app configures dependencies before calling `runApp`.

---

## Technology Stack

| Package / technology | Responsibility |
|---|---|
| Flutter & Dart | Application framework and language |
| flutter_bloc | State management |
| Dio | HTTP client for REST API requests |
| GoRouter | Navigation and route configuration |
| GetIt | Dependency injection |
| Injectable | Dependency registration generation |
| flutter_secure_storage | Secure local storage |
| flutter_screenutil | Responsive sizing |
| flutter_svg | SVG asset rendering |
| google_fonts | Typography |
| shimmer | Loading placeholders |
| flutter_localizations | Flutter localization support |
| intl | Internationalization utilities |
| build_runner | Code generation |

---

## Backend and API

The Flutter client is configured to use:

```text
https://malaeb-api.malaeb-api.workers.dev/api/v1
```

The base URL and endpoint paths are centralized in `lib/core/utils/endpoints.dart`.

### Endpoints referenced by the Flutter client

| HTTP method | Endpoint | Purpose |
|---|---|---|
| POST | `/auth/register` | Register a player |
| POST | `/auth/login` | Authenticate a player |
| POST | `/auth/logout` | Sign out |
| GET | `/offers` | Retrieve featured offers |
| GET | `/pitches?category={category}` | Retrieve pitches filtered by category |
| GET | `/pitches/{pitchId}` | Retrieve pitch details |
| POST | `/bookings` | Create a booking |
| GET | `/profile` | Retrieve the current player's profile |

These are the endpoint paths referenced in the current client source. The complete backend API contract, including all server-side behavior and response fields, should be maintained separately with the backend project/specification.

### Booking request example

The pitch booking data source currently sends the following JSON fields:

```json
{
  "pitchId": "PITCH_ID",
  "date": "YYYY-MM-DD",
  "slotTime": "SELECTED_TIME",
  "paymentMethod": "cash"
}
```

The actual response is parsed by the booking data model.

### Shared API client

The common Dio wrapper is located at `lib/core/services/api_service.dart`.

It provides:

- Centralized base URL and JSON headers.
- Connection and receive timeouts.
- GET, POST, PUT, PATCH, DELETE, and multipart upload helpers.
- Centralized exception conversion through the API error handler.
- Debug-only request, response, and error logging.
- Bearer token header management through `updateToken`.

---

## Localization

The project uses Flutter's generated localization workflow with ARB source files:

- English: `lib/core/localization/l10n/app_en.arb`
- Arabic: `lib/core/localization/l10n/app_ar.arb`

Generated localization classes are stored under `lib/core/localization/generated/`.

The localization resources cover the current onboarding, authentication, home, pitch details, booking confirmation, chat, profile, and pending-route UI.

After editing ARB files, regenerate localization output with:

```bash
flutter gen-l10n
```

---

## Design System and Assets

Shared visual resources are centralized under `lib/core`:

| File / directory | Responsibility |
|---|---|
| `core/theme/app_colors.dart` | Color palette and gradients |
| `core/theme/app_text_styles.dart` | Central typography definitions |
| `core/theme/app_theme.dart` | Material application theme |
| `core/constants/app_dimensions.dart` | Shared dimensions and design baseline |
| `core/assets/app_assets.dart` | Central asset references |
| `core/responsive/screen_util_config.dart` | ScreenUtil configuration |

Assets are organized as follows:

- `assets/icons/` — SVG icons.
- `assets/images/` — images and image-based UI assets.

Typography currently uses Barlow Condensed, Lexend, and Fira Code through the Google Fonts package.

---

## Project Structure

Simplified repository structure:

```text
lib/
├── core/
│   ├── assets/
│   ├── constants/
│   ├── di/
│   ├── error/
│   ├── localization/
│   ├── network/
│   ├── responsive/
│   ├── routing/
│   ├── services/
│   ├── theme/
│   ├── utils/
│   └── widgets/
│
├── features/
│   ├── auth/
│   ├── chat/
│   ├── home/
│   ├── onboard/
│   ├── pitch_details/
│   ├── profile/
│   └── splash/
│
└── main.dart

assets/
├── icons/
└── images/

android/
ios/
linux/
macos/
web/
windows/
test/
```

Each feature contains only the layers and files relevant to its responsibilities.

---

## Getting Started

### Prerequisites

- Flutter SDK compatible with the Dart constraint in `pubspec.yaml` (`^3.13.7`).
- Dart SDK bundled with the selected Flutter SDK.
- An IDE such as Android Studio or VS Code.
- A running emulator, simulator, or connected device.
- Access to the configured Malaeb API.

Check the local Flutter environment:

```bash
flutter doctor
```

### 1. Clone the repository

```bash
git clone https://github.com/AhmedBaheg/malaeb.git
cd malaeb
```

### 2. Install packages

```bash
flutter pub get
```

### 3. Generate project files

Generated localization and Injectable registration files are already part of the repository. When their source definitions change, regenerate them:

```bash
flutter gen-l10n
dart run build_runner build --delete-conflicting-outputs
```

### 4. Run the application

```bash
flutter run
```

Make sure the configured backend is reachable and implements the routes and response structures expected by the client.

---

## Configuration

### API environment

The API URL is currently defined in `lib/core/utils/endpoints.dart`, in `Endpoints.baseUrl`.

To point the app to another backend environment, update this centralized value and confirm that the server supports the endpoint paths and JSON contracts used by the Flutter features.

### Authentication persistence

The auth local data source uses Flutter Secure Storage for the saved token. During startup, dependency initialization reads the stored token and updates the shared API client's Authorization header.

### Localization

Add or update translated messages in both ARB files, then run `flutter gen-l10n`.

---

## Implementation Status

The table below describes the client code and current wiring in this repository. It does not guarantee that a remote service is available at all times.

| Area | Current implementation |
|---|---|
| Splash destination resolution | Implemented using saved onboarding and auth state |
| Onboarding completion persistence | Implemented locally |
| Registration and sign in | Connected to REST API |
| Token persistence and Bearer header | Implemented |
| Sign out request | Connected to the auth API flow |
| Featured offers | Connected to REST API |
| Outdoor/indoor pitch browsing | Connected to REST API |
| Pitch details | Connected to REST API |
| Pitch booking | Connected to REST API; cash is the configured payment method |
| Player profile | Connected to REST API |
| Chat | UI with local in-memory mock data; remote chat is not wired into the current router |
| Forgot password | Placeholder route |
| Deal booking | Placeholder route |
| Booking checkout | Placeholder route |

---

## Development Commands

| Command | Description |
|---|---|
| `flutter pub get` | Install dependencies |
| `flutter run` | Run the app on a connected device |
| `flutter analyze` | Analyze the Dart project |
| `flutter test` | Run automated tests |
| `dart format .` | Format Dart files |
| `flutter gen-l10n` | Generate localization code |
| `dart run build_runner build --delete-conflicting-outputs` | Regenerate Injectable registrations |

---

## Project Reference

The repository includes `PROJECT_REFERENCE.md`, which documents the project's expected architecture, folder organization, design-system usage, localization conventions, and development rules.

Read and follow this document before adding or modifying features so that new work remains consistent with the existing project.

---

## License

There is currently no license file in this repository. Unless a license is added, the repository should be treated as retaining all rights reserved by its owner.
