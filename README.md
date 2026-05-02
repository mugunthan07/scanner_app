# Smart QR Router

A simple QR code scanner that automatically opens the right app or website based on what's in the QR code.

## What It Does

Scan a QR code and the app figures out what it is - whether it's a website, UPI payment link, WhatsApp, Instagram, phone number, or email - and opens it directly in the appropriate app. No extra steps needed.

## Features

- **QR Code Scanning** - Real-time camera scanning with live preview
- **Smart Detection** - Automatically identifies:
  - Website URLs
  - UPI Payment links
  - WhatsApp links
  - Instagram profiles
  - Phone numbers
  - Email addresses
  - Plain text
- **Internet Check** - Verifies connection before opening links that need it
- **Clean Interface** - Simple one-button design to get started

## Tech Stack

- Flutter 3.11+
- Riverpod (state management)
- Mobile Scanner (QR detection)
- URL Launcher (opening apps/links)
- Connectivity Plus (network check)

## Installation

1. Clone the repo
2. Run `flutter pub get`
3. Run the app on your device

```bash
flutter run
```

## How It Works

1. Open the app and tap "Scan QR"
2. Point camera at a QR code
3. The app scans it and opens the appropriate app or link
4. Done

## Supported QR Types

| Type | Example | Opens With |
|------|---------|-----------|
| URL | https://example.com | Browser |
| UPI | upi://pay?... | Payment App |
| WhatsApp | wa.me/9876543210 | WhatsApp |
| Instagram | instagram.com/profile | Instagram |
| Phone | tel:+919876543210 | Phone Dialer |
| Email | mailto:user@example.com | Email App |
| Text | Plain text | Display message |

## Future Ideas

- History of scanned codes
- Custom app routing
- Batch QR scanning
