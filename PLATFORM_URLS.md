# Platform-Specific Backend URLs

## Current Configuration

Your Flutter app is now configured to connect to: **`http://192.168.0.7:9876`**

This works for your **physical iPhone device**.

---

## Different Platform URLs

### 1. Physical iOS Device (iPhone/iPad)
✅ **Currently configured**

```dart
static const String baseUrl = 'http://192.168.0.7:9876';
```

**Requirements:**
- Mac and iPhone must be on the same Wi-Fi network
- Mac's firewall must allow incoming connections on port 9876

---

### 2. iOS Simulator
```dart
static const String baseUrl = 'http://localhost:9876';
```

**Why:** iOS Simulator runs on the Mac itself and can use localhost.

---

### 3. Android Emulator
```dart
static const String baseUrl = 'http://10.0.2.2:9876';
```

**Why:** Android Emulator uses a special IP (`10.0.2.2`) to access the host machine's localhost.

---

### 4. Web (Chrome/Safari)
```dart
static const String baseUrl = 'http://localhost:9876';
```

**Why:** Web runs in the browser on the same machine as the backend.

---

### 5. Physical Android Device
```dart
static const String baseUrl = 'http://192.168.0.7:9876';
```

**Requirements:** Same as physical iOS device - both must be on the same Wi-Fi network.

---

## Quick Switching Solution

To avoid changing the URL every time, you can create a platform-specific configuration:

### Update `lib/config/constants.dart`:

```dart
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;

class AppConstants {
  // API Configuration - Platform aware
  static String get baseUrl {
    if (kIsWeb) {
      // Web
      return 'http://localhost:9876';
    } else if (Platform.isAndroid) {
      // Android - check if emulator or physical device
      return 'http://10.0.2.2:9876'; // For emulator
      // return 'http://192.168.0.7:9876'; // For physical device
    } else if (Platform.isIOS) {
      // iOS - check if simulator or physical device
      // Simulator uses localhost, physical device uses Mac IP
      return 'http://192.168.0.7:9876'; // For physical device
      // return 'http://localhost:9876'; // For simulator
    }
    return 'http://localhost:9876'; // Default fallback
  }
  
  static const String apiPrefix = '/api';
  
  // Rest of your constants...
}
```

---

## If Network Error Persists

### 1. Check Mac's Firewall

**System Settings → Network → Firewall:**
- Make sure firewall allows Node.js or allow port 9876

### 2. Test Backend Connectivity

From your iPhone's Safari browser, try accessing:
```
http://192.168.0.7:9876/health
```

You should see:
```json
{
  "status": "ok",
  "message": "Nurture backend is running",
  "timestamp": "2026-02-01T..."
}
```

### 3. Check Wi-Fi Connection

**Both devices must be on the same Wi-Fi network:**
- Mac Wi-Fi: System Settings → Wi-Fi
- iPhone Wi-Fi: Settings → Wi-Fi

They should show the same network name.

### 4. Find Your Mac's IP Address

If your Mac's IP changes (happens when you switch networks):

```bash
ifconfig | grep "inet " | grep -v 127.0.0.1 | head -1 | awk '{print $2}'
```

Update `constants.dart` with the new IP.

---

## Recommended Development Setup

For easiest development:

1. **Use iOS Simulator** (not physical device)
   - Faster iteration
   - No network issues
   - Use `http://localhost:9876`

2. **For physical device testing:**
   - Use the IP-based URL
   - Ensure both are on same Wi-Fi
   - Check firewall settings

---

## Testing Now

Now that the URL is updated to `http://192.168.0.7:9876`:

1. **Hot restart your Flutter app** (press 'R' in terminal or restart from IDE)
2. **Try signing up** with test credentials
3. **Should work now!** ✅

---

## Current Status

- ✅ Backend running on `http://192.168.0.7:9876`
- ✅ Flutter configured to use `http://192.168.0.7:9876`
- ✅ CORS configured to accept all origins
- ✅ Backend listening on all network interfaces
- ⚠️ Make sure Mac firewall allows port 9876

**Ready to test!**
