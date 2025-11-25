# 📱 I Ching iOS App Setup

Here is how to put this app on your iPhone using Xcode:

## 1. Create a New Xcode Project
1. Open **Xcode**
2. Click **"Create a new Xcode project"**
3. Select **iOS** -> **App**
4. Click **Next**
5. **Product Name**: `IChing`
6. **Interface**: `SwiftUI`
7. **Language**: `Swift`
8. Click **Next** and save it somewhere (e.g., Desktop)

## 2. Add the Files
1. Open the folder I created for you: `IChingiOS/Shared`
2. Drag these folders (`Model`, `Views`) into your Xcode project navigator (left sidebar)
3. Make sure **"Copy items if needed"** is checked
4. You can delete the default `ContentView.swift` that Xcode created, as we have our own

## 3. Update the Entry Point
1. Open `IChingApp.swift` in Xcode
2. Make sure it looks like the one I provided (calling `ContentView()`)

## 4. Add Your Images
1. In Xcode, click on **Assets.xcassets** in the left sidebar
2. Open your `hexagrams` folder in Finder (where we renamed them to `1.png`, `2.png`...)
3. Select all 64 images (`1.png` through `64.png`)
4. **Drag and drop** them into the central area of **Assets.xcassets** in Xcode

## 5. Add Custom Font (Optional)
I used the font "Cinzel" in the code. To make it work:
1. Download "Cinzel" from Google Fonts
2. Drag the `.ttf` file into your Xcode project
3. Add it to `Info.plist` under "Fonts provided by application"
   *(Or just change "Cinzel-Bold" to "Serif" in the code if you want to skip this)*

## 6. Run on iPhone
1. Connect your iPhone to your Mac with a cable
2. Select your iPhone in the top bar of Xcode (where it says "My Mac" or a simulator)
3. Press the **Play** button (▶️) to build and run!

## 🚀 That's it!
You now have a native iOS app with your beautiful cards!
