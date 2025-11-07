# 🏃 FJBV Sports Tracker - App Icon Setup

The running icon (🏃) has been configured as the main app launcher icon!

## ✅ Setup Complete:
- flutter_launcher_icons package installed
- Configuration added to pubspec.yaml
- Icon directory created

## 📝 Required Files (You need to create these):

### 1. **running_icon.png** (1024×1024px)
- White running person icon on transparent background
- Simple, clean design similar to 🏃 emoji

### 2. **running_icon_adaptive.png** (1024×1024px)
- Same as above (for Android adaptive icons)

## 🎨 How to Create the Running Icon:

### Option 1: Use Online Tools (Recommended)
1. Go to [favicon.io](https://favicon.io/emoji-favicons/) or [flaticon.com](https://www.flaticon.com/)
2. Search for "running" or "runner" icons
3. Download a simple white running person icon
4. Resize to 1024×1024px if needed

### Option 2: Use Design Software
1. Open Figma, Canva, or Adobe Illustrator
2. Create a simple running person silhouette:
   - Head: Circle
   - Body: Rectangle
   - Arms: Angled rectangles (running motion)
   - Legs: Angled rectangles (running motion)
   - Feet: Small ovals
3. Make it all white (#FFFFFF) on transparent background
4. Export as PNG, 1024×1024px

### Option 3: Use Material Design Icon
1. Download the Material Design "directions_run" icon from [Material Icons](https://fonts.google.com/icons)
2. Convert to white on transparent background

## 🚀 Generate App Icons:

After creating the PNG files, run:

```bash
flutter pub run flutter_launcher_icons
```

This will automatically create all icon sizes for Android and iOS!

## 📱 Result:
- **Android**: Icons in all mipmap folders
- **iOS**: Icons in AppIcon.appiconset
- **Background**: Blue (#3B82F6)
- **Icon**: White running person (🏃)

The running icon will be your app's launcher icon on both platforms! 🎯
