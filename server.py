#!/usr/bin/env python3
"""
Simple HTTP server for the I Ching Oracle PWA
Run this to test the app locally before deploying
"""

import http.server
import socketserver
import os

PORT = 8000

class MyHTTPRequestHandler(http.server.SimpleHTTPRequestHandler):
    def end_headers(self):
        # Add headers for PWA
        self.send_header('Cache-Control', 'no-store, no-cache, must-revalidate')
        self.send_header('Service-Worker-Allowed', '/')
        super().end_headers()

# Change to the directory where this script is located
os.chdir(os.path.dirname(os.path.abspath(__file__)))

with socketserver.TCPServer(("", PORT), MyHTTPRequestHandler) as httpd:
    print(f"🌟 I Ching Oracle Server Running 🌟")
    print(f"")
    print(f"📱 Open in browser: http://localhost:{PORT}")
    print(f"")
    print(f"To test on iPhone:")
    print(f"1. Make sure your iPhone is on the same WiFi network")
    print(f"2. Find your computer's local IP address")
    print(f"3. Open Safari on iPhone and go to http://YOUR_IP:{PORT}")
    print(f"4. Tap the share button and 'Add to Home Screen'")
    print(f"")
    print(f"Press Ctrl+C to stop the server")
    print(f"")
    
    try:
        httpd.serve_forever()
    except KeyboardInterrupt:
        print("\n\n✨ Server stopped ✨")
