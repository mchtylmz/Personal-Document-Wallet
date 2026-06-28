# Document Wallet

Project name: Document Wallet

Repository slug: personal-document-wallet

Document Wallet is a native iOS app for tracking personal documents such as passports, visas, insurance policies, warranties, subscriptions, invoices, and contracts. The app focuses on expiration dates, reminders, secure notes, document status summaries, and a Free / Pro membership model.

This project currently uses mock login and does not require a real backend.

## Current iOS Scope

- Three-page visual onboarding flow.
- Mock login, register, and forgot password screens.
- Dashboard with document statistics, plan badge, expiring document previews, and quick actions.
- Add document form.
- Document list and document detail screens.
- Expiring soon, categories, and search screens.
- Secure notes screen with Free / Pro lock behavior.
- Subscription screen with mock upgrade behavior.
- Security and notification settings placeholder screens.
- Light, friendly visual style with a reusable app logo and animated splash screen.

## Demo Login

- Email: demo@example.com
- Password: password123

Any valid email format and a password with at least 6 characters can be used in the mock login flow.

## Mock Services

- `MockAuthService`
- `MockUserSession`
- `MockSubscriptionService`
- `MockDocumentRepository`

The demo user is `Demo User` with the email `demo@example.com` and the default plan is Free.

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

```sh
xcodebuild -project PersonalDocumentWallet.xcodeproj -scheme PersonalDocumentWallet -configuration Debug -destination 'generic/platform=iOS Simulator' -derivedDataPath /private/tmp/personal-document-wallet-derived CODE_SIGNING_ALLOWED=NO build
```

## Screenshots

![Home dashboard](docs/screenshots/dashboard.png)

![Document detail](docs/screenshots/document-detail.png)

## Remaining Screenshot Placeholders

- docs/screenshots/onboarding.png
- docs/screenshots/login.png
- docs/screenshots/register.png
- docs/screenshots/add-document.png
- docs/screenshots/document-list.png
- docs/screenshots/expiring-soon.png
- docs/screenshots/secure-notes.png
- docs/screenshots/subscription.png
- docs/screenshots/security-settings.png
- docs/screenshots/notification-settings.png

## Future TODO

- StoreKit subscription integration.
- Real account and sync service.
- Native Android app.
- Production screenshots and App Store assets.

## Links

- LinkedIn: https://www.linkedin.com/in/mmucahityilmazz/
