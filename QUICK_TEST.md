# Quick Test Guide

## ✅ Integration Complete!

The frontend and backend are now fully integrated with email authentication.

## What Was Done

### Backend Changes ✅
1. **Created 3 new authentication endpoints:**
   - `POST /api/auth/signup` - Create new user
   - `POST /api/auth/signin` - Sign in user  
   - `POST /api/auth/signout` - Sign out user

2. **Backend is running on port 9876** ✅

### Frontend Changes ✅
1. **UI updated** - Email/password inputs instead of phone
2. **Dependencies added:**
   - `http` - For API calls
   - `flutter_secure_storage` - For secure token storage
   - `provider` - For state management

3. **New services created:**
   - `auth_service.dart` - Authentication logic
   - `api_service.dart` - HTTP wrapper
   - User model and constants

4. **Features implemented:**
   - Form validation
   - Error handling
   - Loading states
   - Session persistence

## Quick Test (5 minutes)

### Step 1: Start the Flutter App

```bash
cd /Users/anirudhms/Desktop/Projects/nurture
flutter run
```

Choose your device (iOS Simulator, Android Emulator, or Chrome).

### Step 2: Test Sign Up

1. App opens to Auth Screen
2. Tap "Sign Up" if not already there
3. Enter:
   - **Name:** Test User
   - **Email:** test@example.com
   - **Password:** password123
4. Tap "Sign Up" button
5. **Expected:** Loading indicator → Success → Navigate to Onboarding

### Step 3: Check Backend Logs

Look at the terminal running the backend (terminal 6):
```
✅ User created in Clerk: test@example.com
📥 Webhook received: user.created for user user_xxx
✅ User created in Firestore: test@example.com
```

### Step 4: Check Firebase Console (Optional)

1. Go to [Firebase Console](https://console.firebase.google.com)
2. Navigate to Firestore Database
3. Check `users` collection
4. You should see the new user document

### Step 5: Test Sign In

1. **Hot restart** the app or close and reopen
2. You should see the **Auth Screen** again
3. Tap "Sign In" (should already be on sign in)
4. Enter:
   - **Email:** test@example.com  
   - **Password:** password123
5. Tap "Sign In"
6. **Expected:** Loading → Success → Navigate to Onboarding

## Platform-Specific URLs

The backend URL is configured in `lib/config/constants.dart`:

- **iOS Simulator:** `http://localhost:9876` ✅ (configured)
- **Android Emulator:** Need to change to `http://10.0.2.2:9876`
- **Web:** `http://localhost:9876` ✅ (configured)

### If Testing on Android Emulator:

Update `lib/config/constants.dart`:
```dart
static const String baseUrl = 'http://10.0.2.2:9876';
```

## Common Issues & Solutions

### Issue: "Network error"
**Solution:** 
- Ensure backend is running (check terminal 6)
- Check the URL in `constants.dart` matches your platform
- For Android, use `10.0.2.2` instead of `localhost`

### Issue: "Email already exists"
**Solution:** 
- This is correct behavior if you already created the user
- Use "Sign In" instead or try a different email

### Issue: App crashes or form doesn't work
**Solution:**
- Run `flutter clean && flutter pub get`
- Restart the app

## Next Steps

Once basic authentication is working:

1. **Test session persistence:**
   - Close and reopen the app
   - Should skip auth screen if already signed in

2. **Test error cases:**
   - Wrong password
   - Invalid email format
   - Password too short (< 8 chars)

3. **Integrate with other screens:**
   - Update OnboardingScreen to use user data
   - Add profile management
   - Implement logout functionality

## Files to Review

Key files that were modified/created:

**Backend:**
- `nurture-backend/src/controllers/authController.js` - Auth endpoints
- `nurture-backend/src/routes/auth.js` - Route definitions
- `nurture-backend/src/server.js` - Updated endpoint list

**Frontend:**
- `lib/screens/auth_screen.dart` - UI updated
- `lib/services/auth_service.dart` - New service
- `lib/services/api_service.dart` - New service
- `lib/models/user.dart` - New model
- `lib/config/constants.dart` - New config
- `lib/main.dart` - Auth state check
- `pubspec.yaml` - Dependencies added

## Documentation

See `INTEGRATION.md` for comprehensive details on:
- Architecture overview
- Complete API reference
- Detailed flow diagrams
- Security considerations
- Troubleshooting guide

---

**Ready to test! 🚀**

Run `flutter run` and try signing up!
