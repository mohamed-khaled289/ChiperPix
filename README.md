# ChiperPix

**Encrypt. Protect. Share Safely**

ChiperPix is a Flutter application that encrypts an image with a password
and produces a new image made of real visual noise. The encrypted data is
stored inside the pixels of that noise image, so the result can be saved
and shared as an ordinary PNG file. Anyone who has the file and the correct
password can restore the original image exactly. A wrong password, or any
change to the encrypted file, is detected and decryption is refused.

## Screenshots

| Splash | Encrypt | Encryption Result | Decrypt | Decryption Result |
|---|---|---|---|---|
| <img src="docs/screenshots/splash.png" width="160"> | <img src="docs/screenshots/encrypt.png" width="160"> | <img src="docs/screenshots/encryption_result.png" width="160"> | <img src="docs/screenshots/decrypt.png" width="160"> | <img src="docs/screenshots/decryption_result.png" width="160"> |

## What the app does

- **Encrypt Image** — choose a photo, enter a password, and get an
  encrypted noise image (`.cpx.png`) that can be downloaded and shared.
- **Decrypt Image** — choose an encrypted ChiperPix file, enter the same
  password, and the original image is restored.
- **Result screen** — shows the real encrypted noise image, a success
  message, and the technical details of the operation (algorithm, key
  derivation, entropy, and a hex preview of the ciphertext).
- Clear messages for the user when something goes wrong, such as a wrong
  password, an empty file, or a file that was not encrypted with ChiperPix.

## How it works

1. The user picks an image and enters a password.
2. A 256-bit key is derived from the password using **PBKDF2-HMAC-SHA256**
   with **210,000 iterations** and a random 16-byte salt.
3. The image bytes are encrypted with **AES-256-GCM** using a random
   12-byte nonce. GCM also produces a 16-byte authentication tag.
4. The header (format magic `CPX1`, iteration count, salt, nonce), the
   ciphertext, and the tag are written into the RGB pixels of a new PNG
   image. That PNG is the visual noise the user sees and saves.
5. For decryption, the app reads the pixels back, rebuilds the package,
   derives the key from the entered password, and verifies the GCM tag
   before returning the original image.

Because the salt and nonce are random for every operation, encrypting the
same image twice with the same password produces two different noise
images.

## Security notes

- Encryption is real cryptography (AES-256-GCM), not a visual effect. The
  noise image *is* the ciphertext.
- The password is never stored. Without it, the original image cannot be
  recovered.
- The authentication tag means tampering is detected: if even one pixel of
  the encrypted file changes, decryption fails.
- The encrypted PNG must be sent as a **file/document**, not as a compressed
  photo. Compression or resizing changes the pixels and destroys the data.
- Older ChiperPix packages (`.cpx` files and the earlier PNG container
  format) can still be opened.

## Screens

| Screen | Purpose |
| --- | --- |
| Splash | App logo and tagline |
| Encrypt Image | Import a photo and encrypt it with a password |
| Encryption Result | Real noise image, success state, operation details, download |
| Decrypt Image | Import an encrypted file and restore the original image |

The interface follows the ChiperPix design (393 × 852): a near-black
background, blue primary actions, dashed import area, and Poppins/Inter
typography. All design values live in `lib/core` and are used by name.

## Tech stack

- **Flutter / Dart**
- `cryptography` — PBKDF2 key derivation and AES-256-GCM
- `file_picker` — importing images and saving result files
- `flutter_screenutil` — responsive sizing from the design frame
- Heavy cryptography runs in a separate isolate so the interface stays
  responsive while encrypting.

## Project structure

```text
lib/
  core/        Colors, spacing, text styles, assets, routes, utilities
  models/      Imported file and encryption result models
  screens/     Splash, home (encrypt/decrypt), and result screens
  services/    Encryption service and the noise-PNG encoder/decoder
  widgets/     Shared UI pieces (drop zone, password field, buttons, ...)
test/          Unit and widget tests
assets/        Original design images (PNG) and fonts
```

## Running the app

```bash
flutter pub get
flutter run
```

## Building an APK

```bash
flutter build apk --release
```

The APK is created at:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## Tests

```bash
flutter analyze
flutter test
```

The tests cover the encryption round trip (encrypt then decrypt returns the
original bytes), wrong-password rejection, the noise-PNG encoding, and the
main screens and widgets.
