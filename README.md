# 📚 Bazar Books

A Flutter mobile application for browsing and discovering books, built with Supabase as the backend.

## Features

- **Authentication** — Sign up, sign in, and password reset via Supabase Auth
- **Dashboard** — Browse featured books, authors, and vendors in a scrollable home screen
- **Book Catalog** — Grid view of all available books with cover images and pricing
- **Book Details** — View individual book information and add to wishlist
- **Wishlist** — Save books locally using SharedPreferences (works without an account)
- **Authors** — Browse all authors with bios and profile images
- **Vendors** — Browse all book vendors
- **Profile** — View account info and log out

## Tech Stack

| Layer | Technology |
|---|---|
| Framework | Flutter (Dart) |
| Backend / Database | Supabase (PostgreSQL) |
| Authentication | Supabase Auth |
| Local Storage | SharedPreferences |
| State Management | Flutter `setState` |

## Project Structure

```
lib/
├── main.dart                        # App entry point, Supabase init, routes
├── models/
│   ├── book.dart                    # Book model
│   ├── authors.dart                 # Author model
│   ├── vendors.dart                 # Vendor model
│   └── profile.dart                 # User profile model
├── services/
│   ├── supabase_services.dart       # Supabase API calls (auth + tables)
│   └── guest_wishlist_service.dart  # Local wishlist via SharedPreferences
├── screens/
│   ├── splash/
│   │   └── splash_screen.dart       # Splash + session check
│   ├── auth/
│   │   ├── sign_in_screen.dart
│   │   ├── sign_up_screen.dart
│   │   └── forgot_password_screen.dart
│   ├── home/
│   │   ├── home_screen.dart         # Bottom nav shell
│   │   ├── dashboard_screen.dart    # Home tab
│   │   ├── book_list_screen.dart    # Books tab
│   │   ├── book_details_screen.dart
│   │   ├── authors_screen.dart
│   │   └── vendors_screen.dart
│   ├── wishlist/
│   │   └── wishlist_screen.dart
│   └── profile/
│       └── profile_screen.dart
└── widgets/
    └── book_card.dart               # Reusable book card widget
```

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (>=3.35.0)
- Dart SDK ^3.9.0
- A [Supabase](https://supabase.com) project

### Installation

1. Clone the repository:
   ```bash
   git clone <your-repo-url>
   cd bazar_booksmobileapp
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Configure Supabase — open `lib/main.dart` and replace the URL and anon key with your own project credentials:
   ```dart
   await Supabase.initialize(
     url: 'YOUR_SUPABASE_URL',
     anonKey: 'YOUR_SUPABASE_ANON_KEY',
   );
   ```

4. Run the app:
   ```bash
   flutter run
   ```

## Database Schema

The app expects the following tables in your Supabase project:

**`books`** — `id`, `title`, `description`, `price`, `image_url`, `author_id`, `vendor_id`

**`authors`** — `id`, `name`, `bio`, `image_url`

**`vendors`** — `id`, `name`, `email`, `image_url`

**`profiles`** — `id`, `username`, `email`, `image_url`

## Supported Platforms

- Android
- iOS
- Web
- macOS
- Linux
- Windows

## Dependencies

| Package | Purpose |
|---|---|
| `supabase_flutter` | Backend, auth, and database |
| `shared_preferences` | Local wishlist persistence |
| `gotrue` | Auth helpers |
| `flutter_dotenv` | Environment variable support |
| `cupertino_icons` | iOS-style icons |

## Contributing

Pull requests are welcome. For major changes, please open an issue first to discuss what you'd like to change.

## License

This project is private and not published to pub.dev.
