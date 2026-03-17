# GlowGuide 🧴✨

A skincare product discovery app built with **SwiftUI**, showcasing modern iOS development practices including MVVM architecture, async/await networking, reusable components, and robust state management.

> Built as a portfolio project demonstrating iOS development skills relevant to AI-powered beauty/skincare applications.

---

## Screenshots

| Product List | Filters Active | Product Detail |
|:---:|:---:|:---:|
| ![List](screenshots/list.png) | ![Filters](screenshots/filters.png) | ![Detail](screenshots/detail.png) |

---

## Features

- **Product Browsing** — Scrollable product list with card-based UI
- **Search** — Real-time search across product names, brands, and ingredients
- **Multi-Filter** — Filter by product category and skin type simultaneously
- **Detail View** — Rich product detail with ratings, ingredients, and skin type compatibility
- **State Management** — Full loading → success → error state handling with retry support
- **Pull to Refresh** — Refreshable product list
- **Favorites** — Toggle favorite products (UI-ready for backend persistence)

## Architecture

```
GlowGuide/
├── Models/
│   ├── Product.swift            # Data models with Codable conformance
│   └── LoadingState.swift       # Generic loading state enum
├── ViewModels/
│   ├── ProductListViewModel.swift    # List logic, search, filtering
│   └── ProductDetailViewModel.swift  # Detail logic, favorites, ingredients
├── Views/
│   ├── ProductListView.swift    # Main list screen
│   ├── ProductDetailView.swift  # Detail screen with FlowLayout
│   └── Components/
│       ├── ReusableComponents.swift  # Cards, badges, loading/error/empty states
│       └── FilterBar.swift          # Category & skin type filter chips
├── Services/
│   └── ProductService.swift     # API layer with protocol + mock data
└── GlowGuideApp.swift          # App entry point
```

### Key Design Decisions

| Concern | Approach |
|---|---|
| **Architecture** | MVVM with `@StateObject` / `@Published` for reactive UI binding |
| **Networking** | Protocol-based service (`ProductServiceProtocol`) for testability and dependency injection |
| **State Management** | Generic `LoadingState<T>` enum ensuring exhaustive handling of idle/loading/success/error |
| **Async Operations** | Swift `async/await` with `@MainActor` for thread-safe UI updates |
| **UI Composition** | Reusable components (`ProductCard`, `FilterChip`, `LoadingView`, `ErrorView`, `EmptyStateView`) |
| **Layout** | Custom `FlowLayout` (SwiftUI `Layout` protocol) for wrapping ingredient tags |

## Tech Stack

- **Language:** Swift 5.9+
- **UI Framework:** SwiftUI
- **Minimum Target:** iOS 17.0
- **Architecture:** MVVM
- **Concurrency:** async/await, @MainActor
- **No external dependencies** — 100% native Apple frameworks

## API Integration

The app is built with a protocol-based networking layer (`ProductServiceProtocol`), currently using mock data to simulate API responses with realistic network delays. Switching to a live REST API requires only updating the `ProductService` implementation:

```swift
// Current: Mock data with simulated delay
func fetchProducts() async throws -> [Product] {
    try await Task.sleep(nanoseconds: 1_000_000_000)
    return Product.mockProducts
}

// Production: Real API call
func fetchProducts() async throws -> [Product] {
    let (data, response) = try await session.data(from: url)
    try validateResponse(response)
    return try decoder.decode(ProductResponse.self, from: data).products
}
```

## Getting Started

1. Clone the repository
2. Open `GlowGuide.xcodeproj` in Xcode 15+
3. Select an iOS 17+ simulator
4. Build and run (⌘R)

## What This Demonstrates

- Clean **SwiftUI** view composition and navigation (`NavigationStack`, `NavigationLink`)
- **MVVM** separation of concerns (Views are declarative, ViewModels handle logic)
- **Generic state management** that scales across features
- **Protocol-oriented** service layer ready for real API integration
- **Reusable component library** (standardized cards, badges, states)
- **Custom Layout** implementation (`FlowLayout` using SwiftUI's `Layout` protocol)
- **Responsive filtering** with animated state transitions
- Professional code organization with **MARK comments** and documentation

---

## License

MIT License — feel free to use as reference or starting point.
