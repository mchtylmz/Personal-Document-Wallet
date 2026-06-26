# Future PHP Backend Plan

This document defines the future backend direction for Personal Document Wallet. No backend code is part of the current iOS-first phase.

## Phase Boundary

The current app phase uses local demo data, mock login, mock register, mock forgot password, mock user session, and mock subscription state. The PHP backend will be introduced in a later phase after the native iOS foundation is stable.

The backend must not become a dependency for the first iOS release candidate. The app should keep working locally with demo data while backend integration is prepared behind service and repository boundaries.

## Proposed Folder Strategy

The PHP backend can be created in one of two ways:

- Separate repository: recommended when backend and mobile release cycles become independent.
- Future `backend/` folder: acceptable for early contract testing if the project remains a single product workspace.

If a folder is added later, the planned structure can be:

```text
backend/
  app/
  config/
  database/
  public/
  routes/
  storage/
  tests/
  docker/
```

Docker is useful for the future PHP backend local API, database, queue, and mail testing environment. Docker is not planned for native iOS builds.

## API Modules

### Auth API

Planned responsibilities:

- Login with email and password.
- Register a Free account.
- Forgot password request.
- Password reset completion.
- Logout and token revocation.
- Refresh session token.

Initial endpoint candidates:

- `POST /auth/login`
- `POST /auth/register`
- `POST /auth/forgot-password`
- `POST /auth/reset-password`
- `POST /auth/logout`
- `POST /auth/refresh`

### User Profile API

Planned responsibilities:

- Return current user profile.
- Update display name and basic preferences.
- Return account status flags used by the mobile app.

Initial endpoint candidates:

- `GET /me`
- `PATCH /me`

### Subscription Status API

Planned responsibilities:

- Return Free or Pro state.
- Return document limits and feature flags.
- Keep StoreKit receipt validation or App Store Server API decisions for a later payment integration phase.

Initial endpoint candidates:

- `GET /subscription`
- `POST /subscription/refresh`

### Document Sync API

Planned responsibilities:

- Sync document records between local mobile storage and backend.
- Support create, update, delete, and conflict metadata.
- Avoid storing real file attachments until secure file storage is explicitly designed.

Initial endpoint candidates:

- `GET /documents`
- `POST /documents`
- `GET /documents/{id}`
- `PATCH /documents/{id}`
- `DELETE /documents/{id}`
- `POST /documents/sync`

### Secure Notes API

Planned responsibilities:

- Store secure-note metadata only after encryption and privacy decisions are complete.
- Decide whether notes are encrypted on device before upload.
- Keep the first implementation conservative and transparent to users.

Initial endpoint candidates:

- `GET /secure-notes`
- `POST /secure-notes`
- `PATCH /secure-notes/{id}`
- `DELETE /secure-notes/{id}`

### Reminder Preferences API

Planned responsibilities:

- Store reminder windows such as 7, 15, and 30 days.
- Sync notification preferences across devices.
- Keep actual local notification scheduling on device.

Initial endpoint candidates:

- `GET /reminder-preferences`
- `PUT /reminder-preferences`

### Device Registration API

Planned responsibilities:

- Register device identifiers for future push notification or sync diagnostics.
- Track platform, app version, and notification permission status.
- Avoid collecting unnecessary device data.

Initial endpoint candidates:

- `POST /devices`
- `PATCH /devices/{id}`
- `DELETE /devices/{id}`

## Mock API Contract

The iOS mock services should keep their response shape close to the future API contract:

- `MockAuthService` maps to Auth API.
- `MockUserSession` maps to User Profile API and token/session state.
- `MockSubscriptionService` maps to Subscription Status API.
- `MockDocumentRepository` maps to Document Sync API.
- Secure notes and reminder settings remain local placeholders until backend security decisions are complete.

Example response shape guidelines:

- Use stable string IDs or UUIDs.
- Use ISO 8601 timestamps.
- Use explicit `plan` values such as `free` and `pro`.
- Use explicit feature flags instead of hardcoded UI assumptions.
- Use `updatedAt` and `deletedAt` fields for future sync conflict handling.

## Future Database Table Strategy

Candidate tables:

- `users`
- `user_profiles`
- `subscriptions`
- `subscription_events`
- `documents`
- `document_categories`
- `secure_notes`
- `reminder_preferences`
- `devices`
- `sessions`
- `audit_logs`

Document records should support:

- Owner user ID.
- Category.
- Title.
- Expiration date.
- Description.
- Reminder preferences.
- Attachment metadata placeholder.
- Sync timestamps.
- Soft delete metadata.

## Token And Session Approach

The future backend should use token-based auth with short-lived access tokens and refresh tokens. Mobile session storage must use the platform keychain when real tokens are introduced.

Planned decisions:

- Access token TTL.
- Refresh token rotation.
- Device-bound session records.
- Logout and remote revoke behavior.
- Rate limits for auth endpoints.
- Password reset token expiration.

## API Security Notes

Security decisions must be explicit before production backend work begins:

- HTTPS only.
- Server-side validation on every endpoint.
- Rate limiting for auth and sensitive endpoints.
- Audit logging for account, subscription, and destructive document actions.
- Least-privilege data collection.
- Clear privacy wording for secure notes and attachments.
- Encryption strategy before any sensitive note or file sync.
- No production secrets committed to the repository.

## iOS Integration Preparation

The iOS app should keep using protocol-shaped services so mock implementations can be replaced later:

- Auth service protocol.
- Subscription service protocol.
- Document repository protocol.
- User session store.
- Reminder preference store.

The first network integration should be narrow:

1. Replace mock login with Auth API.
2. Replace mock profile with User Profile API.
3. Replace mock subscription state with Subscription Status API.
4. Add document sync behind an explicit user setting.
5. Revisit secure notes only after encryption and privacy requirements are finalized.
