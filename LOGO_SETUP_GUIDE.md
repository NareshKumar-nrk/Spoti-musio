# 🎨 Musiq Logo Setup Guide

## ✅ Files Created

Your **Gradient Note** logo files are ready in `assets/icons/`:

- ✅ `musiq_logo_gradient_note.svg` - Master logo (1024×1024)
- ✅ `musiq_logo_gradient_note_512.svg` - Web size (512×512)
- ✅ `musiq_logo_fg.svg` - Android adaptive foreground
- ✅ `musiq_logo_bg.svg` - Android adaptive background
- ✅ `gradient_note_preview.html` - Preview page

---

## 🚀 Quick Setup (3 Steps)

### **Step 1: Update Dependencies**
```bash
flutter pub get
```

### **Step 2: Generate App Icons**

#### **Option A: Using Flutter Launcher Icons (Recommended)**
```bash
dart run flutter_launcher_icons
```

This will automatically generate icons for:
- ✅ Android (adaptive icons)
- ✅ iOS (app store & device icons)
- ✅ Windows
- ✅ Linux
- ✅ macOS

#### **Option B: Manual Conversion**

If you prefer manual control, use the Python script:
```bash
python convert_logo.py
```

Or convert SVG to PNG manually using Inkscape:
```bash
# Android launcher
inkscape --export-width=1024 --export-height=1024 \
  assets/icons/musiq_logo_gradient_note.svg \
  -o android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png

# iOS app store
inkscape --export-width=1024 --export-height=1024 \
  assets/icons/musiq_logo_gradient_note.svg \
  -o ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-1024x1024.png
```

### **Step 3: Rebuild Your App**
```bash
flutter clean
flutter pub get
flutter run
```

---

## 📱 Platform-Specific Setup

### **Android**

**Files already updated:**
- ✅ `android/app/src/main/AndroidManifest.xml` - App name changed to "Musiq"
- ✅ `pubspec.yaml` - Icon paths configured

**Generated files** (after running flutter_launcher_icons):
- `android/app/src/main/res/mipmap-*/ic_launcher.png` - Launcher icons
- `android/app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml` - Adaptive icon

**Manual setup** (if not using auto-generator):
1. Convert SVG to PNG at these sizes:
   - `mipmap-mdpi`: 48×48
   - `mipmap-hdpi`: 72×72
   - `mipmap-xhdpi`: 96×96
   - `mipmap-xxhdpi`: 144×144
   - `mipmap-xxxhdpi`: 192×192

---

### **iOS**

**Files already updated:**
- ✅ `ios/Runner/Info.plist` - App name changed to "Musiq"
- ✅ `pubspec.yaml` - Icon paths configured

**Generated files**:
- `ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-*.png` - All sizes

**Manual setup**:
1. Convert SVG to PNG: 1024×1024 for App Store
2. Generate all required sizes (20pt, 29pt, 40pt, 60pt, 76pt, 83.5pt, 1024pt)
3. Update `Contents.json` in AppIcon.appiconset

---

### **Windows**

**Files already updated:**
- ✅ `windows/CMakeLists.txt` - Project name changed to "musiq"
- ✅ `windows/runner/Runner.rc` - App metadata updated
- ✅ `pubspec.yaml` - Icon paths configured

**Generated files**:
- `windows/runner/resources/app_icon.ico` - Multi-size ICO file

**Manual setup**:
1. Convert SVG to PNG: 256×256
2. Create ICO file with multiple sizes (16, 32, 48, 64, 128, 256)
3. Use online converter: https://convertio.co/png-ico/

---

### **Linux**

**Files already updated:**
- ✅ `linux/CMakeLists.txt` - App name changed to "musiq"
- ✅ `pubspec.yaml` - Icon paths configured

**Generated files**:
- `linux/flutter/assets/icon.png` - 512×512 PNG

**Manual setup**:
```bash
inkscape --export-width=512 --export-height=512 \
  assets/icons/musiq_logo_gradient_note.svg \
  -o linux/flutter/assets/icon.png
```

---

## 🎨 Logo Specifications

### **Design:**
- **Name:** Gradient Note
- **Style:** Rounded square (curved corners)
- **Colors:** Pink (#FF006E) → Purple (#7B2CBF) → Blue (#00B4D8)
- **Background:** Dark (#0D0D0D)
- **Corner Radius:** 22% of size (e.g., 226px for 1024px)

### **Color Palette:**
```
🎨 Pink Red:    #FF006E
🎨 Purple:      #7B2CBF
🎨 Ocean Blue:  #00B4D8
🎨 Cyan:        #00D4FF
🎨 Dark BG:     #0D0D0D
```

---

## 🧪 Testing

### **1. Check Icons Locally**
```bash
flutter run
```

### **2. Build for Release**
```bash
# Android
flutter build apk --release

# iOS
flutter build ios --release

# Windows
flutter build windows --release

# Linux
flutter build linux --release
```

### **3. Verify on Device**
- Install on actual device (not just emulator)
- Check icon appears correctly in launcher
- Test adaptive icon on Android 8.0+
- Verify icon looks good on light/dark backgrounds

---

## 🐛 Troubleshooting

### **Icons not updating?**
```bash
flutter clean
flutter pub get
flutter pub run flutter_launcher_icons
flutter run
```

### **Android adaptive icon issues?**
- Ensure you're using Android 8.0+ for testing
- Check `ic_launcher.xml` references correct foreground/background
- Verify SVG files are in correct location

### **iOS icon not showing?**
- Check `Contents.json` in AppIcon.appiconset
- Ensure all required sizes are generated
- Rebuild Xcode project: `flutter build ios`

### **Windows icon still old?**
- Delete `build/windows` folder
- Rebuild: `flutter build windows`
- Check taskbar cache (may need restart)

---

## 📋 Checklist

- [ ] Run `flutter pub get`
- [ ] Generate icons: `dart run flutter_launcher_icons`
- [ ] Verify Android manifest has "Musiq" name
- [ ] Verify iOS Info.plist has "Musiq" name
- [ ] Check all platform CMakeLists.txt updated
- [ ] Rebuild app: `flutter clean && flutter build`
- [ ] Test on actual devices
- [ ] Verify icons look good on all platforms
- [ ] Update README with new screenshots (optional)

---

## 🎉 Success!

Your Musiq app now has:
- ✅ Modern gradient note logo
- ✅ Rounded square design
- ✅ Consistent branding across all platforms
- ✅ Blue theme throughout the app
- ✅ Smooth animations and glassmorphism

**Preview your logo:** Open `assets/icons/gradient_note_preview.html` in browser

---

## 📞 Need Help?

If you encounter issues:
1. Check Flutter documentation: https://docs.flutter.dev
2. Check flutter_launcher_icons: https://pub.dev/packages/flutter_launcher_icons
3. Review error messages in terminal
4. Try manual PNG conversion as fallback

---

**Happy coding! 🎵**
