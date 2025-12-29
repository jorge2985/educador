frontend/
├── android/                  # Android specific
├── ios/                     # iOS specific
├── lib/
│   ├── src/
│   │   ├── core/            # Core functionality
│   │   │   ├── constants/
│   │   │   ├── errors/
│   │   │   ├── themes/
│   │   │   ├── utils/
│   │   │   └── widgets/     # Reusable widgets
│   │   ├── data/            # Data layer
│   │   │   ├── datasources/
│   │   │   │   ├── local/
│   │   │   │   └── remote/
│   │   │   ├── models/
│   │   │   ├── repositories/
│   │   │   └── service_locator.dart
│   │   ├── domain/          # Business logic
│   │   │   ├── entities/
│   │   │   ├── repositories/
│   │   │   ├── usecases/
│   │   │   └── value_objects/
│   │   └── presentation/    # UI Layer
│   │       ├── features/
│   │       │   ├── auth/
│   │       │   │   ├── bloc/
│   │       │   │   ├── pages/
│   │       │   │   ├── widgets/
│   │       │   │   └── auth_injection.dart
│   │       │   ├── dashboard/
│   │       │   ├── learning/
│   │       │   │   ├── routes/
│   │       │   │   ├── units/
│   │       │   │   ├── evaluations/
│   │       │   │   └── ...
│   │       │   ├── profile/
│   │       │   ├── payments/
│   │       │   ├── admin/
│   │       │   └── onboarding/
│   │       ├── routes/
│   │       │   ├── app_router.dart
│   │       │   └── route_constants.dart
│   │       └── shared/
│   │           ├── animations/
│   │           ├── dialogs/
│   │           └── loading/
│   ├── main.dart            # App entry point
│   └── app.dart             # Root widget
├── assets/
│   ├── images/
│   ├── icons/
│   ├── fonts/
│   └── lottie/
├── test/                    # Unit tests
├── integration_test/        # Integration tests
└── pubspec.yaml