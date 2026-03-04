# Musiq Logo Files - Usage Guide

## 📁 Created Logo Files

### SVG Files (in `assets/icons/`):
1. **musiq_logo.svg** - Full detailed logo (512x512)
2. **musiq_logo_simple.svg** - Simplified version for small sizes
3. **musiq_logo_android.svg** - Android adaptive icon foreground (1024x1024)
4. **musiq_logo_bg.svg** - Android adaptive icon background (1024x1024)

---

## 🔄 Converting SVG to PNG

### Option 1: Using Inkscape (Free)
```bash
# Install Inkscape: https://inkscape.org/

# Convert for Android
inkscape --export-type="png" --export-width=512 --export-height=512 \
  assets/icons/musiq_logo_android.svg -o assets/icons/musiq_logo_android.png

# Convert for iOS
inkscape --export-type="png" --export-width=1024 --export-height=1024 \
  assets/icons/musiq_logo_simple.svg -o assets/icons/musiq_logo_ios.png
```

### Option 2: Using Online Converter
- Visit: https://cloudconvert.com/svg-to-png
- Upload SVG files
- Set dimensions (512x512 or 1024x1024)
- Download PNG files

### Option 3: Using Flutter Package
Add to `pubspec.yaml`:
```yaml
dev_dependencies:
  flutter_launcher_icons: ^0.14.4
```

Then run:
```bash
flutter pub run flutter_launcher_icons
```

---

## 📱 Platform-Specific Icon Setup

### Android Adaptive Icons

**Files needed:**
- `android/app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml`
- `android/app/src/main/res/mipmap-anydpi-v26/ic_launcher_round.xml`
- `android/app/src/main/res/drawable/ic_launcher_foreground.xml`
- `android/app/src/main/res/drawable/ic_launcher_background.xml`

**ic_launcher_foreground.xml:**
```xml
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="108dp"
    android:height="108dp"
    android:viewportWidth="1024"
    android:viewportHeight="1024">
    <!-- Convert SVG paths to Android vector paths -->
</vector>
```

### iOS App Icon

**Size:** 1024x1024px PNG
**Location:** `ios/Runner/Assets.xcassets/AppIcon.appiconset/`

**Contents.json:**
```json
{
  "images" : [
    {
      "size" : "1024x1024",
      "idiom" : "universal",
      "filename" : "musiq_logo_ios.png",
      "platform" : "ios"
    }
  ],
  "info" : {
    "author" : "xcode",
    "version" : 1
  }
}
```

### Windows App Icon

**Sizes needed:**
- 256x256px (main icon)
- 48x48px (taskbar)
- 32x32px (title bar)

**Location:** `windows/runner/resources/app_icon.ico`

### Linux App Icon

**Size:** 512x512px or SVG
**Location:** `linux/flutter/assets/icon.png` or `linux/packaging/icon.svg`

---

## 🎨 Logo Color Palette

```
Primary Blue:    #00B4D8 (Ocean Blue)
Secondary Blue:  #0096C7 (Deep Blue)
Dark Blue:       #0077B6 (Navy Blue)
Light Blue:      #48CAE4 (Sky Blue)
Background:      #0D0D0D (Almost Black)
Surface:         #1A1A1A (Dark Gray)
```

---

## 📐 Safe Zones for Icons

### Android
- **Total:** 108x108dp
- **Safe zone:** 66x66dp (center)
- **Keep important elements within 66dp circle**

### iOS
- **Total:** 1024x1024px
- **Safe zone:** ~66% center
- **Apple adds rounded corners automatically**

### General Rule
- Keep logo elements within 80% of canvas
- Leave padding for platform-specific cropping

---

## 🛠️ Next Steps

1. **Convert SVG to PNG** using one of the methods above
2. **Replace existing icons** in platform-specific folders
3. **Update pubspec.yaml** flutter_launcher_icons config
4. **Rebuild app** to see new icons
5. **Test on all platforms** (Android, iOS, Windows, Linux)

---

## 📝 Notes

- SVG files are scalable and can be converted to any size
- Keep the original SVG files as master copies
- PNG files should be generated at 2x and 3x sizes for retina displays
- Test icons on actual devices (not just emulators)

---

**Logo designed for Musiq Music Player** 🎵
Colors match the app's blue gradient theme
