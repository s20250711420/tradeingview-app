# 📈 ProTerminal for macOS

A high-density, native macOS stock market terminal inspired by classic institutional trading desks. Built with **SwiftUI** and **Swift Charts** for zero-lag performance, pure `#000000` OLED dark mode, and instant multi-panel market analysis.

![Platform](https://shields.io)
![Swift](https://shields.io)
![License](https://shields.io)

---

## ✨ Key Features

- **Pro Terminal Visuals:** Pure black (`#000000`) canvas with high-contrast amber (`#FF9900`) headers, neon green (`#00F266`) gains, and bright red (`#FF3838`) losses.
- **Zero-Scroll 6-Panel Grid:**
  - **Watchlist Sidebar:** One-click switching across tracked tickers with live mini-quotes.
  - **Top Live Bar:** Real-time price, dollar/percent delta, after-hours quote, and an instant ticker switcher (`0700.HK`, `NVDA`, `AAPL`, etc.).
  - **Interactive Price Chart:** Native `Swift Charts` candlesticks with 50-day & 200-day moving averages and bottom volume bars.
  - **Size & Liquidity Box:** Market cap, today's volume, 30-day average volume, public float, and a calculated **Liquidity Ratio Alert Badge** (flags stocks trading ≥ 1.5x normal volume).
  - **Ownership Breakdown:** Insider vs. institutional ownership percentages plus a Top Institutional Holders table.
  - **Valuation & Live Wire:** P/E ratio, TTM revenue, profit margin, and a ticker-filtered news feed.

---

## 🚀 Quick Install (Pre-Compiled App)

1. Go to the [**Releases**](../../releases) page on the right sidebar.
2. Download **`ProTerminal-macOS.zip`**.
3. Unzip and drag **`ProTerminal.app`** into your `/Applications` folder.
4. *(First launch only)* Right-click **`ProTerminal.app` → Open** to bypass macOS Gatekeeper for unsigned open-source builds.

---

## 🛠️ Build from Source

Requires **macOS 13.0+** and **Xcode Command Line Tools** (`xcode-select --install`).

```bash
git clone https://github.com
cd ProTerminalMac
chmod +x build_mac_app.sh
./build_mac_app.sh
```

This compiles the SwiftUI source directly into `ProTerminal.app` and packages `ProTerminal-macOS.zip`.

---

## 📂 Project Structure

```text
ProTerminalMac/
├── .github/workflows/release.yml   # Automated macOS .zip build on GitHub Releases
├── Sources/
│   ├── ProTerminalApp.swift        # App entry & dark window configuration
│   ├── Models.swift                # Stock models, liquidity ratio logic & sample data
│   ├── TerminalView.swift          # Fixed 6-panel grid, watchlist & search bar
│   └── ChartPanelView.swift        # Swift Charts candlesticks, MAs & volume bars
├── build_mac_app.sh                # Local 1-click compiler & .app bundler
├── .gitignore
└── README.md
```

---

## 📄 License

MIT License — free to fork, modify, and build upon.
