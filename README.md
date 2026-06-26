# Personal Document Wallet

Project name: Personal Document Wallet

Repository slug: personal-document-wallet

Personal Document Wallet is a native iOS-first mobile app for tracking personal documents such as passports, visas, insurance policies, warranties, subscriptions, invoices, and contracts. The app focuses on expiration dates, reminder planning, secure notes, document status summaries, and a Free / Pro membership model.

This project currently uses mock login and does not require a real backend.

## Product Phases

- Phase 1: Native iOS app built with Swift, SwiftUI, Xcode, iOS 17+, MVVM, mock auth, mock subscription, and local demo data.
- Phase 2: Separate native Android app with native-quality platform UX.
- Phase 3: PHP backend for authentication, profile, subscription state, document sync, secure notes, reminders, and device registration.

## Current iOS Scope

The app is being built as a local-first SwiftUI application. The current implementation includes the foundation for:

- Onboarding, login, register, and forgot password mock flows.
- Dashboard with document statistics, Free / Pro badge, expiring document previews, and upgrade prompts.
- Add document form with validation planning and attachment placeholders.
- Document list and document detail screens.
- Expiring soon screen for overdue and upcoming documents.
- Category summary and document search screens.
- Secure notes screen with Free / Pro lock behavior.
- Subscription / paywall screen with mock upgrade behavior.
- Security and notification settings placeholder screens.

## Demo Login

- Email: demo@example.com
- Password: password123

Any valid email format and a password with at least 6 characters can be used in the mock login flow.

## Mock Services

The first phase runs without production services:

- `MockAuthService` handles login, register, and forgot password behavior.
- `MockUserSession` keeps the local demo session state.
- `MockSubscriptionService` controls Free / Pro state and mock upgrade.
- `MockDocumentRepository` provides local demo documents.

The demo user is `Demo User` with the email `demo@example.com` and the default plan is Free.

## Privacy And Local-First Note

The first phase is local-first and mock-driven. Document records, demo user state, and subscription status are planned to work locally until the future PHP API phase is implemented.

Secure notes and attachments are treated carefully in this phase. The app does not claim production-grade encrypted sync or secure file vault behavior until those features are explicitly designed and implemented.

## Future Backend Plan

Future backend planning lives in `docs/backend-plan.md`. It describes the planned PHP API modules, mock-to-real service transition, database table candidates, token/session approach, and API security notes without adding backend code to this phase.

Planned future API areas:

- Auth API
- User profile API
- Subscription status API
- Document sync API
- Secure notes API
- Reminder preferences API
- Device registration API

## Requirements

- macOS
- Xcode with iOS Simulator support
- iOS 17+ target

The project does not use React Native, Expo, or a web-based hybrid stack.

## Running With Xcode

1. Open `PersonalDocumentWallet.xcodeproj` in Xcode.
2. Select the `PersonalDocumentWallet` scheme.
3. Select an iOS Simulator.
4. Run the app.

## Build Check

The project can be checked from the terminal with:

```sh
xcodebuild -project PersonalDocumentWallet.xcodeproj -scheme PersonalDocumentWallet -configuration Debug -destination 'generic/platform=iOS Simulator' -derivedDataPath /private/tmp/personal-document-wallet-derived CODE_SIGNING_ALLOWED=NO build
```

## iOS Simulator

The native iOS app requires macOS, Xcode, and an iOS Simulator. Docker is not a realistic build target for the iOS app because Xcode and the simulator require macOS.

## Screenshot Placeholders

- docs/screenshots/onboarding.png
- docs/screenshots/login.png
- docs/screenshots/register.png
- docs/screenshots/dashboard.png
- docs/screenshots/add-document.png
- docs/screenshots/document-list.png
- docs/screenshots/document-detail.png
- docs/screenshots/expiring-soon.png
- docs/screenshots/secure-notes.png
- docs/screenshots/subscription.png
- docs/screenshots/security-settings.png
- docs/screenshots/notification-settings.png

Real screenshots will be captured after the native iOS screens are visually reviewed in the simulator.

## Documentation

- `README_tr.md`: Turkish project documentation.
- `docs/backend-plan.md`: Future PHP backend planning.
- `docs/screenshots/README.md`: Screenshot placeholder list.
- `docs/store-listing/app-description-en.md`: English store listing draft.
- `docs/store-listing/app-description-tr.md`: Turkish store listing draft.
- `docs/store-listing/app-store-assets.md`: Store screenshot, icon, launch, and claim guardrail plan.
- `steps/`: Step-by-step implementation notes.

## Docker Support

Docker will not be used for the native iOS build flow. Docker may be useful in the future PHP backend phase for local API, database, queue, and mail testing.

## Links

- LinkedIn: https://www.linkedin.com/in/mmucahityilmazz/
