# Cloudna

A private, end-to-end encrypted space for two people, built with Flutter and Supabase.

## Why Cloudna

I built Cloudna for me and my girlfriend: a private, encrypted place for our memories. The plan is to grow it into a
shared vault that keeps them safe if a disk fails, and unreadable if the data leaks.

## Demo

https://github.com/user-attachments/assets/31d41424-ee2b-489c-bbd4-65bc1571a488

_Sorry about the ugly wallpaper. I asked an AI for one, took the very first result and never asked for a second shot._

## Features

- **No email or phone number.** A 12-word recovery phrase is your account.
- **Pairing by tag.** Both people enter each other's 8-character tag to create a shared space.
- **Encrypted chat** with replies, editing, deleting and jump-to-message.
- **Encrypted photo attachments**, compressed before upload, with blurred previews.
- **Live updates**, typing indicator and online status.

## Future features

- **Shared storage:** a private place to keep and browse both partners' files, beyond chat attachments.
- **Shared bucket list:** add goals together and check them off.
- **Shared calendar:** plan dates and keep track of anniversaries.

All three are planned to use the same end-to-end encryption as chat. See the [roadmap](ROADMAP.md) for what comes first.

## How the encryption works

**In short:** your messages and photos are locked on your device with a key that only you and your partner can work out.
The server stores them locked.

```mermaid
flowchart LR
    P[Your recovery phrase] --> K[Your private key]
    K --> SK[Shared space key]
    PK[Partner's public key] --> SK
    SK --> E[Encrypted messages and photos]
```

1. **You get a recovery phrase.** The app creates 12 words on your device. From them it derives your keys: a private key
   that stays with you, and a public key that others can see. Your 8-character tag comes from the public key.
2. **You pair with your partner.** Your app combines your private key with your partner's public key. Their app does the
   reverse. Both arrive at the same **space key**, without it ever being sent in readable form.
3. **Everything is encrypted before upload.** Messages, photos and file details are locked with the space key, and only
   unlocked on your two devices.

### Technical details

| Purpose            | How it works                                                                                            |
|--------------------|---------------------------------------------------------------------------------------------------------|
| Recovery phrase    | 12 words (BIP-39), generated on the device                                                              |
| Private key        | Derived from the phrase's seed with HMAC-SHA256, used with X25519                                       |
| Account password   | Derived from the same seed with a different label, so it reveals neither the phrase nor the private key |
| Space key          | X25519 key agreement between your private key and your partner's public key                             |
| Content encryption | AES-256-GCM with the space key                                                                          |

#### How the space key is stored

The database holds a separate encrypted copy of the space key for each partner (`space_members.encrypted_space_key`).
Each app creates its own copy before sending the pairing request:

1. It generates a temporary (ephemeral) X25519 key pair.
2. It combines the temporary private key with the user's own public key to get a wrapping key.
3. It encrypts the space key with AES-256-GCM using the wrapping key.
4. It stores the temporary public key, nonce, encrypted space key and authentication tag together. The temporary private
   key is discarded.

To open the copy, the app combines the user's private key with the stored temporary public key, which gives the same
wrapping key.

Why this matters:

- **The server never holds a usable key.** A copy of the database alone can't decrypt anything.
- **Each copy opens for one person.** Only the matching private key can unwrap it.
- **Restoring is simple.** On a new device, the recovery phrase recreates the private key, which unwraps the stored
  copy.
- **It allows a planned recovery flow.** If one partner loses their recovery phrase, they create a new account. The
  other partner, who still has the space key, wraps it for the new account's public key. The shared history becomes
  readable again without re-encrypting anything.

The private key is kept in `flutter_secure_storage`. The database also enforces access with row level security: only
members of a space can read its messages and files.

### What the database sees

Messages, file details and file contents are stored only as ciphertext.

![Messages table: message content is stored as ciphertext](docs/screenshots/messages.png)

Uploaded files are stored as encrypted binary data, so the server can't preview them:

![Storage bucket: an encrypted file with no preview](docs/screenshots/storage.png)

## Threat model and limitations

Cloudna protects message and photo **content** from someone who can read the database or storage. It has not been
independently audited.

- **Partner verification is planned.** The app currently relies on the server to deliver your partner's public key. If
  the server itself were compromised during pairing, it could substitute a different key and read what you share. A
  planned check will let partners confirm each other's keys directly.
- **User tags and public keys can be listed.** This exposes no message content and doesn't allow account access. A
  planned change will return a partner's public key only after both people have paired.
- **No forward secrecy.** The space key is derived from both long-term keys and does not rotate. If a private key leaks,
  past and future content is exposed. Key rotation isn't planned for now, but it may be added in the future.
- **Encryption hides content, not activity.** The server can't read your messages or photos, but it can see which two
  accounts share a space, their tags and public keys, when messages and files are sent, how large files are, and which
  messages are replies or have attachments.
- **The recovery phrase cannot be reset.** Keeping it safe is your responsibility: lose it and the account is gone. A
  planned recovery flow will let a partner who still holds their keys wrap the space key for your new account, restoring
  the shared space.

## Tech stack

| Area          | Choice                                      |
|---------------|---------------------------------------------|
| App           | Flutter (Android and web)                   |
| State         | Riverpod                                    |
| Models        | Freezed, json_serializable                  |
| Navigation    | go_router                                   |
| Backend       | Supabase: Auth, Postgres, Realtime, Storage |
| Cryptography  | `cryptography`, `bip39_mnemonic`            |
| Local storage | Hive, flutter_secure_storage                |

## Getting started

You need the Flutter SDK, Docker and
the [Supabase CLI](https://supabase.com/docs/guides/local-development/cli/getting-started).

1. Install dependencies:

   ```sh
   flutter pub get
   ```

2. Start Supabase and apply the migrations. `db reset` erases any existing local data.

   ```sh
   supabase start
   supabase db reset --local
   ```

3. Copy `.env.example` to `.env.dev` and fill in the API URL and publishable key printed by `supabase status`.

4. Run the app against local Supabase, choosing the platform with `-d`:

   ```sh
   flutter run --dart-define-from-file=.env.dev -d chrome         # web
   flutter run --dart-define-from-file=.env.dev -d <device-id>    # Android device or emulator
   ```

   Run `flutter devices` to list device IDs.

On an Android emulator, use `10.0.2.2` instead of `127.0.0.1` in `.env.dev`.

### Supported platforms

Only **Android** and **web** are supported. Other platforms (iOS, Windows, macOS and Linux apps) have not been tested.

### Production

To use your own hosted Supabase project:

1. Create a project in the [Supabase dashboard](https://supabase.com/dashboard).

2. Apply the migrations. They create the tables, policies, `files` storage bucket and scheduled cleanup job.

   ```sh
   supabase login
   supabase link --project-ref <your-project-ref>
   supabase db push
   ```

3. In **Authentication → Sign In / Providers → Email**, turn off **Confirm email**. The app signs up with generated
   addresses that can't receive mail.

4. Put the project's URL and publishable key in `.env`. The env file alone decides which backend the app uses.

5. Run or build the app, and create your two accounts.

6. To keep your space private, turn off **Allow new users to sign up** under **Authentication → Sign In / Providers**.

```sh
flutter run --dart-define-from-file=.env -d chrome    # run
flutter build apk --dart-define-from-file=.env        # build the Android APK
flutter build web --dart-define-from-file=.env        # build the web app
```

### Code generation

After changing annotated models, providers or routes:

```sh
dart run build_runner build
```

## Join in

Cloudna started as something for the two of us, but you're welcome to make it yours too.

- **Make your own space:** my hosted instance is private and closed to new sign-ups, so host a copy for you and your
  partner by following the [Production](#production) steps.
- **Share your ideas:** found a bug or wish it did something more? Open an issue. For security problems, please contact
  the maintainer privately.
- **Build it with me (for developers):** if you're comfortable with Flutter, Supabase or applied cryptography, pull
  requests are welcome. And open an issue first for bigger changes. See [CONTRIBUTING.md](CONTRIBUTING.md) to get
  started.

## License

Copyright (C) 2026 hussainmdev.

Cloudna is licensed under the [GNU Affero General Public License v3.0](LICENSE). You can use, change and host it, but if you distribute a modified version or let others use it over a network, you must share its source under the same license.
