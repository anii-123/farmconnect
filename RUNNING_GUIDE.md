# 🚀 Running FarmConnect - Complete Guide

## ✅ **RECOMMENDED: Use Android Emulator or Physical Device**

For the **BEST EXPERIENCE** with **FULL FUNCTIONALITY**, use Android:

### Option 1: Android Emulator (Recommended)

```bash
# Start Android Studio and launch an emulator
# OR use command line:
flutter emulators --launch <emulator_id>

# Then run:
cd e:\farmer
flutter run
```

### Option 2: Physical Android Device

1. Enable **Developer Options** on your Android phone
2. Enable **USB Debugging**
3. Connect phone via USB
4. Run:
   ```bash
   cd e:\farmer
   flutter run
   ```

---

## 🌐 Web Version (Chrome) - Alternative

The web version has some limitations due to platform differences:

### Known Limitations on Web:
- ❌ Some Material 3 theme features may not compile
- ⚠️ GPS location uses fallback coordinates
- ⚠️ Some packages have limited web support

### If you still want to try web:

```bash
cd e:\farmer
flutter run -d chrome --web-renderer html
```

---

## 📱 **Why Android is Better for This App**

| Feature | Android | Web (Chrome) |
|---------|---------|--------------|
| GPS Location | ✅ Full Support | ⚠️ Limited |
| Database | ✅ SQLite | ⚠️ IndexedDB |
| Permissions | ✅ Native | ⚠️ Browser-based |
| Performance | ✅ Excellent | ⚠️ Good |
| Material 3 | ✅ Full Support | ⚠️ Limited |
| **Recommended** | ✅ **YES** | ❌ No |

---

## 🎯 Quick Start (Android)

### Step 1: Check Available Devices

```bash
flutter devices
```

You should see your Android emulator or connected device.

### Step 2: Run the App

```bash
cd e:\farmer
flutter run
```

### Step 3: Test All Features

1. **Registration Form** - All 3 steps
2. **PIN Code Auto-Fill** - Try PIN: 440026 (Nagpur)
3. **GPS Location** - Grant permission when asked
4. **Distance Calculation** - Works perfectly
5. **Dashboard** - View statistics
6. **Farmers List** - Search, filter, sort
7. **Detail View** - View complete information

---

## 🔧 Troubleshooting

### If No Devices Found:

1. **For Emulator:**
   - Open Android Studio
   - Tools → AVD Manager
   - Create/Start an emulator

2. **For Physical Device:**
   - Enable Developer Options
   - Enable USB Debugging
   - Connect via USB
   - Allow USB debugging on phone

### If Build Fails:

```bash
flutter clean
flutter pub get
flutter run
```

---

## 📦 Build Release APK

Once you've tested the app, build a release APK:

```bash
flutter build apk --release
```

The APK will be at:
```
build/app/outputs/flutter-apk/app-release.apk
```

You can install this APK on any Android device!

---

## 🎥 For Demo Video

### Recommended Setup:

1. **Use Android Emulator** (best for screen recording)
2. **Or use Physical Device** with screen recording app
3. **Record in landscape** for better visibility
4. **Show all features:**
   - Splash screen
   - Dashboard
   - Registration (all 3 steps)
   - PIN code auto-fill
   - GPS location
   - Distance calculation
   - Farmers list
   - Search & filter
   - Detail view

---

## ✅ All Features Work on Android

- ✅ Multi-step registration form
- ✅ PIN code auto-fill (India Post API)
- ✅ GPS location access
- ✅ Distance calculation (Haversine formula)
- ✅ SQLite database
- ✅ Search & filter
- ✅ Beautiful Material Design 3 UI
- ✅ Smooth animations
- ✅ All validations

---

## 🎉 Summary

### **For Assignment Submission:**

1. ✅ **Use Android** (emulator or device)
2. ✅ **Test all features**
3. ✅ **Record demo video**
4. ✅ **Build release APK**
5. ✅ **Submit with documentation**

### **Documentation Provided:**

- ✅ `README.md` - Complete project documentation
- ✅ `DESIGN_SYSTEM.md` - Design guide
- ✅ `PROJECT_STATUS.md` - Implementation summary
- ✅ `QUICK_START.md` - Quick start guide
- ✅ `WEB_SETUP.md` - Web setup (if needed)
- ✅ This file - Complete running guide

---

## 📞 Need Help?

### Common Commands:

```bash
# Check Flutter installation
flutter doctor

# List devices
flutter devices

# Run on specific device
flutter run -d <device_id>

# Build APK
flutter build apk --release

# Clean project
flutter clean

# Get dependencies
flutter pub get
```

---

**Last Updated:** December 11, 2025  
**Status:** ✅ **READY TO RUN ON ANDROID**  
**Recommendation:** 📱 **Use Android for best experience!**
