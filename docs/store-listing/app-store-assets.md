# Store Asset Preparation

## Screenshot Order

Planned screenshot sequence:

1. `docs/screenshots/onboarding.png`
2. `docs/screenshots/login.png`
3. `docs/screenshots/dashboard.png`
4. `docs/screenshots/add-document.png`
5. `docs/screenshots/document-list.png`
6. `docs/screenshots/document-detail.png`
7. `docs/screenshots/expiring-soon.png`
8. `docs/screenshots/secure-notes.png`
9. `docs/screenshots/subscription.png`
10. `docs/screenshots/security-settings.png`
11. `docs/screenshots/notification-settings.png`

Screenshots should be captured only after simulator visual QA. The first store set should prioritize dashboard, expiring soon, document list, add document, and subscription screens.

## App Icon Placeholder Direction

The icon should feel light, trustworthy, and practical. The current design direction favors an inviting light interface, with navy used as an anchor color rather than a heavy dark theme.

Current generated preview:

- `docs/store-listing/logo-preview.png`

Implemented icon concept:

- Rounded document or wallet outline.
- Small checkmark or date marker.
- Light background.
- Navy primary shape.
- Amber or green detail for reminder/status meaning.

## Launch Screen Placeholder Direction

The generated native launch screen should stay simple, while the app-level animated splash can carry the brand moment after the app starts:

- Light background.
- App name or compact brand mark.
- No marketing copy.
- No busy illustration.

Current animated splash direction:

- SwiftUI `SplashView`.
- Reusable `AppLogoMark`.
- Soft spring logo entrance.
- Short loading pulse.
- Automatic transition into onboarding, login, or main tabs.

## Store Claim Guardrails

Avoid claims that are not true in the current phase:

- Real payment processing.
- Production account system.
- Production cloud sync.
- Certified identity vault.
- Encrypted backup.
- Real notification delivery if only placeholder preferences are implemented.

Safer wording:

- Local-first.
- Mock login for the current phase.
- Free / Pro model planned.
- Secure notes planned carefully.
- Future PHP backend sync planned.

## Pre-Submission Checklist

- App name and bundle display name are aligned.
- Demo login still works.
- Mock subscription behavior is clearly disclosed in review notes.
- Screenshots match the actual simulator UI.
- Privacy wording avoids unsupported security claims.
- StoreKit/payment wording is not used until real billing is implemented.
- Future backend wording is framed as planned, not currently active.
