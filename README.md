# Thrasher 🥃

A bourbon-hunting iOS app. Thrasher surfaces sightings of allocated and
hard-to-find bottles at local retailers — the kind of intel that normally lives
scattered across Google reviews, Yelp, and group chats — and pins them on a map
with the price someone actually paid.

The idea: allocated bourbons (Stagg Jr., Blanton's, Weller, Eagle Rare, E.H.
Taylor, …) don't release on a schedule. Stores get random, small allocations
and often mark them up hard. Thrasher gives hunters a way to find the bottle
they want at a fair price instead of defaulting to whatever the shop down the
street is gouging for.

## How it works

An (eventual) backend AI scanner reads public reviews, store posts, and
community tips, extracts bottle + store + price + freshness, and turns each into
a **sighting**. Search a bottle by name and Thrasher shows everywhere it's been
spotted, cheapest first, with a markup-over-MSRP warning. Add bottles to your
**watchlist** to get alerted the moment one turns up nearby. A cheap monthly
subscription unlocks unlimited watches and real-time alerts.

This repo currently ships the full SwiftUI front end driven by realistic mock
data (`SampleData.swift`) so the whole experience is navigable without a
backend.

## Features

- **Hunt** — search bottles, filter by category, see the best price found and
  how many stores have it.
- **Bottle detail** — every sighting sorted by price, with the source of the
  intel (Google review, Yelp, community tip, store post), confidence level,
  markup over MSRP, and how fresh the tip is.
- **Map** — all recent sightings pinned to their store, color-coded by markup;
  tap a pin to call the store or get directions.
- **Watchlist** — track bottles and see a feed of matching alerts.
- **Account / Paywall** — Thrasher Pro subscription (monthly / annual).

## Project layout

```
Thrasher/
├── ThrasherApp.swift          App entry point
├── Models/
│   ├── Models.swift           Bottle, Store, Sighting
│   └── SampleData.swift       Mock intel
├── ViewModels/
│   └── HuntStore.swift        Observable app state
├── Views/
│   ├── RootView.swift         Tab bar
│   ├── DiscoverView.swift     Hunt / search
│   ├── BottleDetailView.swift Sightings for a bottle
│   ├── MapView.swift          Map of sightings
│   ├── WatchlistView.swift    Tracked bottles & alerts
│   ├── AccountView.swift      Settings
│   └── PaywallView.swift      Subscription
└── Resources/                 Theme & formatters
```

## Requirements

- Xcode 16+
- iOS 17.0+

## Running

Open `Thrasher.xcodeproj` in Xcode, select the **Thrasher** scheme and an iOS 17
simulator, and run. The project uses Xcode's file-system-synchronized groups, so
new files added under `Thrasher/` are picked up automatically.

## Roadmap

- Real backend feeding the sighting stream from the AI scanner
- Push notifications for watchlist alerts
- StoreKit 2 for the Pro subscription
- User-submitted sightings and confirmations
