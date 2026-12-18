# Roadmap

Where Cloudna is heading. Stability and trust come before new features. Plans may change, and there are no fixed dates.

## 0.9: Stability and cleanup

- [ ] Fix deleting a message that has replies
- [ ] Allow deleting photo messages that have no text
- [ ] Prevent editing a partner's messages, enforced by the database
- [ ] Make the typing and online channel private
- [ ] Clear cached data on logout
- [ ] Fix the tag alphabet without locking out existing accounts
- [ ] Move encryption code into its own folder under `core/`
- [ ] Move to hybrid post-quantum encryption
- [ ] Move hardcoded strings into localization files (l10n)
- [ ] Move message fetching into database functions (RPC)
- [ ] Add tests for encryption, pairing and database access rules
- [ ] Run `flutter analyze` and tests in CI

## 0.10: Storage and polish

- [ ] Shared storage for files beyond chat attachments
- [ ] Size limit for uploaded files
- [ ] Date banners between days in the chat
- [ ] Seen indicator
- [ ] Make tags copyable
- [ ] Log out from the pairing screen
- [ ] App logo
- [ ] Updated light theme wallpaper

## 1.0: Trust and reliability

- [ ] Back up and export your messages and files
- [ ] Delete your account or your shared space
- [ ] App lock with PIN or biometrics
- [ ] Voice messages
- [ ] Push notifications that don't reveal message content
- [ ] Let partners verify each other's keys
- [ ] Return a partner's public key only after both people have paired
- [ ] Recovery flow: a partner restores access for the other's new account

## Later

- [ ] Shared bucket list
- [ ] Shared calendar
- [ ] Video messages
- [ ] Voice and video calls with WebRTC
- [ ] Animations
- [ ] Offline support: read saved messages and write new ones without internet, then sync when you reconnect
- [ ] Migrate the backend to a Go server
- [ ] Move file storage to Cloudflare R2

All shared features are planned to be end-to-end encrypted.

## Want to help?

Pick an item and see [CONTRIBUTING.md](CONTRIBUTING.md). For bigger ones, open an issue first.
