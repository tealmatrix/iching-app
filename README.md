# 🌟 I Ching Oracle App

A beautiful Progressive Web App (PWA) featuring your 64 hand-painted I Ching hexagram cards.

## ✨ Features

- **Cast the Coins**: Traditional 3-coin method to generate hexagrams
- **View Your Paintings**: Display all 64 of your beautiful hexagram artworks
- **Browse & Search**: Explore all hexagrams with search functionality
- **Changing Lines**: See which lines are changing in your reading
- **Install on iPhone**: Add to home screen for a native app experience
- **Offline Support**: Works without internet connection once installed

## 📱 Installing on iPhone

### Method 1: Local Testing (Same WiFi Network)

1. **Start the server on your computer:**
   ```bash
   python3 server.py
   ```

2. **Find your computer's IP address:**
   - Mac: System Settings → Network → Your WiFi → IP Address
   - Or run in terminal: `ipconfig getifaddr en0`

3. **On your iPhone:**
   - Connect to the same WiFi network
   - Open Safari
   - Go to `http://YOUR_COMPUTER_IP:8000`
   - Tap the Share button (box with arrow)
   - Tap "Add to Home Screen"
   - Name it "I Ching Oracle"
   - Tap "Add"

### Method 2: Deploy Online (Recommended for Permanent Use)

You can deploy this app for free using:

- **Netlify**: Drag and drop your folder at netlify.com/drop
- **Vercel**: Import from GitHub at vercel.com
- **GitHub Pages**: Push to GitHub and enable Pages

Once deployed, open the URL in Safari on your iPhone and add to home screen.

## 🎨 App Icons

Before installing, you should generate the app icons:

1. Open `generate-icons.html` in a browser
2. Right-click on each canvas and save as:
   - `icon-192.png`
   - `icon-512.png`
3. Place these files in the same directory as `index.html`

## 🚀 Running Locally

```bash
# Start the development server
python3 server.py

# Open in browser
# Go to http://localhost:8000
```

## 📁 Project Structure

```
1111IchingApp/
├── index.html          # Main app HTML
├── style.css           # Styling and design system
├── app.js             # App logic and I Ching calculations
├── hexagram-data.js   # All 64 hexagram titles and quotes
├── manifest.json      # PWA manifest for installation
├── service-worker.js  # Offline functionality
├── server.py          # Local development server
├── hexagrams/         # Your 64 painted hexagram images
└── coins/             # Coin images (if needed)
```

## 🎯 Using the App

### Casting the I Ching

1. Tap "Cast the Coins"
2. Focus on your question
3. Tap "Flip Coins" six times to build your hexagram
4. View your result with your painted card and wisdom quote

### Browsing Hexagrams

1. Tap "Browse Hexagrams"
2. Scroll through all 64 cards
3. Use the search bar to find specific hexagrams
4. Tap any card to see the full painting and quote

## 🔧 Customization

### Updating Quotes

Edit `hexagram-data.js` to change the quotes for each hexagram.

### Styling

All visual design is in `style.css`. The app uses:
- **Colors**: Cosmic purple/blue theme
- **Fonts**: Cinzel (display) and Inter (body)
- **Animations**: Smooth transitions and coin flips

## 🌐 Browser Support

- **iOS Safari**: Full support ✅
- **Chrome/Edge**: Full support ✅
- **Firefox**: Full support ✅

## 📝 Notes

- Images are loaded from the `hexagrams/` folder
- Make sure all 64 hexagram images are properly named (e.g., `01_The_Creative.png`)
- The app works offline once installed as a PWA
- Changing lines are highlighted during casting

## 🎨 Design Philosophy

This app combines:
- **Ancient Wisdom**: Traditional I Ching oracle system
- **Modern Design**: Sleek UI with smooth animations
- **Personal Touch**: Your hand-painted hexagram cards
- **Mobile First**: Optimized for iPhone with PWA capabilities

---

Made with ✨ for divination and contemplation
