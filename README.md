# Personal Document Wallet

Project name: Personal Document Wallet

Repository slug: personal-document-wallet

## Project Summary

Personal Document Wallet is planned as a native mobile app for tracking personal documents such as passports, visas, insurance policies, warranties, subscriptions, invoices, and contracts. The app will focus on expiration dates, reminders, secure notes, and clear document status summaries.

## Product Phases

- Phase 1: Native iOS app built with Swift, SwiftUI, Xcode, iOS 17+, mock auth, mock subscription, and local demo data.
- Phase 2: Separate native Android app with native-quality platform UX.
- Phase 3: PHP backend for authentication, profile, subscription state, document sync, secure notes, reminders, and device registration.

This project currently uses mock login and does not require a real backend.

## Demo Login

- Email: demo@example.com
- Password: password123

## Privacy And Local-First Note

The first phase is local-first and mock-driven. Document records, demo user state, and subscription status are planned to work locally until the future PHP API phase is implemented.

## Running With Xcode

Open `PersonalDocumentWallet.xcodeproj` in Xcode, select an iOS Simulator, and run the app from the `PersonalDocumentWallet` scheme.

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

## Docker Support

Docker will not be used for the native iOS build flow. Docker may be useful in the future PHP backend phase for local API, database, queue, and mail testing.

## Links

- LinkedIn: https://www.linkedin.com/in/mmucahityilmazz/
