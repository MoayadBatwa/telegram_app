# Telegram App Clone - Capstone I

A Flutter capstone project inspired by Telegram, focused on clean architecture, modern UI, and smooth user experience.

## Project Overview

This application recreates core messaging app flows such as authentication, chat list, message view, contacts, settings, profile, and account management. The project is built to follow capstone requirements with organized structure and scalable state management.

## Key Features

- Login flow with BLoC state handling
- Bottom navigation with multiple main sections
- Chat list screen with navigation to conversation screen
- Contacts screen with utility actions
- Profile and settings screens
- Account and logout flows
- Lottie-based feedback in error dialog
- Image picker integration support

## Tech Stack

- Flutter (Dart SDK ^3.11.1)
- BLoC / flutter_bloc
- GoRouter for navigation
- flutter_hooks for local widget logic
- image_picker for media selection
- lottie and flutter_animate for UI effects
- json_serializable + freezed for models and code generation

## App Structure

The project is organized by feature and shared core layers:

```text
lib/
	core/
		models/
		routes/
		theme/
		widgets/
	data/
	features/
		auth/
		contacts/
		home/
		login/
		message/
		picker/
		profile/
		settings/
```

## Main Routes

- `/login`
- `/chat`
- `/contacts`
- `/settings`
- `/profile`
- `/account`
- `/contact-info`
- `/logout`

## Getting Started

1. Clone the repository.
2. Open the project folder in VS Code or Android Studio.
3. Install dependencies:

```bash
flutter pub get
```

4. Run code generation (if needed):

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

5. Run the app:

```bash
flutter run
```

## Capstone Notes

- Uses BLoC for state management.
- Uses GoRouter for app navigation.
- Includes multiple functional pages beyond the minimum requirement.
- Organized into clear feature modules for maintainability.

## Screenshots

Add your app screenshots in this section. You can create a folder named `screenshots/` in the project root and link images like this:

```md
### Login Screen
![Login Screen](screenshots/login.png)

### Log-Out Screen
![Log-Out Screen](screenshots/log-out.png)

### Chats Screen
![Chats Screen](screenshots/chats.png)

### Message Screen
![Message Screen](screenshots/message.png)

### Contacts Screen
![Contacts Screen](screenshots/contacts.png)

### Settings Screen
![Settings Screen](screenshots/settings.png)

### Profile Screen
![Profile Screen](screenshots/profile.png)

### added Wrong-Number Screen
![Wrong-Number Screen](screenshots/login.png)

### added Photo-Picker Screen
![Photo-Picker Screen](screenshots/login.png)
```
