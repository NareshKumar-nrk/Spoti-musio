import os
import subprocess
from pathlib import Path

# This script converts the SVG logo to PNG files for all platforms
# Requires: Inkscape installed (https://inkscape.org/)

def convert_svg_to_png():
    svg_file = "assets/icons/musiq_logo_gradient_note.svg"
    
    # Android sizes
    android_sizes = {
        'mipmap-mdpi': 48,
        'mipmap-hdpi': 72,
        'mipmap-xhdpi': 96,
        'mipmap-xxhdpi': 144,
        'mipmap-xxxhdpi': 192,
    }
    
    # iOS sizes
    ios_sizes = {
        'Icon-App-20x20@1x': 20,
        'Icon-App-20x20@2x': 40,
        'Icon-App-20x20@3x': 60,
        'Icon-App-29x29@1x': 29,
        'Icon-App-29x29@2x': 58,
        'Icon-App-29x29@3x': 87,
        'Icon-App-40x40@1x': 40,
        'Icon-App-40x40@2x': 80,
        'Icon-App-40x40@3x': 120,
        'Icon-App-60x60@2x': 120,
        'Icon-App-60x60@3x': 180,
        'Icon-App-76x76@1x': 76,
        'Icon-App-76x76@2x': 152,
        'Icon-App-83.5x83.5@2x': 167,
        'Icon-App-1024x1024': 1024,
    }
    
    print("🎨 Converting Musiq Logo to PNG files...")
    print("=" * 50)
    
    # Check if Inkscape is installed
    try:
        subprocess.run(['inkscape', '--version'], check=True, capture_output=True)
        print("✓ Inkscape found!")
    except (subprocess.CalledProcessError, FileNotFoundError):
        print("❌ Inkscape not found!")
        print("Please install Inkscape from: https://inkscape.org/")
        print("Or use an online converter: https://cloudconvert.com/svg-to-png")
        return
    
    # Create Android PNG files
    print("\n📱 Creating Android icons...")
    for folder, size in android_sizes.items():
        output_path = f"android/app/src/main/res/{folder}/ic_launcher.png"
        os.makedirs(os.path.dirname(output_path), exist_ok=True)
        
        cmd = [
            'inkscape',
            f'--export-width={size}',
            f'--export-height={size}',
            f'--export-filename={output_path}',
            svg_file
        ]
        
        try:
            subprocess.run(cmd, check=True, capture_output=True)
            print(f"  ✓ {folder}: {size}x{size}px")
        except subprocess.CalledProcessError as e:
            print(f"  ❌ Failed to create {folder}: {e}")
    
    # Create iOS PNG files
    print("\n🍎 Creating iOS icons...")
    ios_assets_path = "ios/Runner/Assets.xcassets/AppIcon.appiconset"
    os.makedirs(ios_assets_path, exist_ok=True)
    
    for name, size in ios_sizes.items():
        output_path = f"{ios_assets_path}/{name}.png"
        
        cmd = [
            'inkscape',
            f'--export-width={size}',
            f'--export-height={size}',
            f'--export-filename={output_path}',
            svg_file
        ]
        
        try:
            subprocess.run(cmd, check=True, capture_output=True)
            print(f"  ✓ {name}: {size}x{size}px")
        except subprocess.CalledProcessError as e:
            print(f"  ❌ Failed to create {name}: {e}")
    
    # Create Windows icon
    print("\n🪟 Creating Windows icon...")
    windows_icon_path = "windows/runner/resources/app_icon.ico"
    os.makedirs(os.path.dirname(windows_icon_path), exist_ok=True)
    
    # Create multiple sizes for ICO
    temp_pngs = []
    for size in [16, 32, 48, 64, 128, 256]:
        temp_png = f"temp_icon_{size}.png"
        temp_pngs.append(temp_png)
        
        cmd = [
            'inkscape',
            f'--export-width={size}',
            f'--export-height={size}',
            f'--export-filename={temp_png}',
            svg_file
        ]
        
        try:
            subprocess.run(cmd, check=True, capture_output=True)
        except subprocess.CalledProcessError:
            pass
    
    # Combine PNGs into ICO (requires additional tool)
    print("  ℹ️ For Windows ICO, use online converter or ImageMagick")
    print(f"  ℹ️ Temporary PNGs created: {', '.join(temp_pngs)}")
    
    # Create Linux icon
    print("\n🐧 Creating Linux icon...")
    linux_icon_path = "linux/flutter/assets/icon.png"
    os.makedirs(os.path.dirname(linux_icon_path), exist_ok=True)
    
    cmd = [
        'inkscape',
        '--export-width=512',
        '--export-height=512',
        f'--export-filename={linux_icon_path}',
        svg_file
    ]
    
    try:
        subprocess.run(cmd, check=True, capture_output=True)
        print(f"  ✓ Linux icon: 512x512px")
    except subprocess.CalledProcessError as e:
        print(f"  ❌ Failed to create Linux icon: {e}")
    
    # Clean up temp files
    for temp_png in temp_pngs:
        if os.path.exists(temp_png):
            os.remove(temp_png)
    
    print("\n" + "=" * 50)
    print("✅ Conversion complete!")
    print("\n📝 Next steps:")
    print("  1. Update pubspec.yaml with new icon references")
    print("  2. Update Android manifest (already done)")
    print("  3. Update iOS Info.plist (already done)")
    print("  4. Rebuild your app: flutter clean && flutter build")

if __name__ == "__main__":
    convert_svg_to_png()
