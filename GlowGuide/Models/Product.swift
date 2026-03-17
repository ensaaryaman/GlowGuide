import Foundation

// MARK: - Product Model

struct Product: Identifiable, Codable, Equatable {
    let id: Int
    let name: String
    let brand: String
    let category: ProductCategory
    let description: String
    let price: Double
    let rating: Double
    let reviewCount: Int
    let imageURL: String
    let ingredients: [String]
    let skinTypes: [SkinType]
    let isFavorite: Bool
    
    /// Formatted price string with currency symbol
    var formattedPrice: String {
        String(format: "$%.2f", price)
    }
    
    /// Star rating text representation (e.g., "4.5 ★")
    var ratingText: String {
        String(format: "%.1f ★", rating)
    }
}

// MARK: - Product Category

enum ProductCategory: String, Codable, CaseIterable {
    case cleanser = "Cleanser"
    case moisturizer = "Moisturizer"
    case serum = "Serum"
    case sunscreen = "Sunscreen"
    case mask = "Mask"
    case toner = "Toner"
    
    var icon: String {
        switch self {
        case .cleanser: return "drop.fill"
        case .moisturizer: return "humidity.fill"
        case .serum: return "flask.fill"
        case .sunscreen: return "sun.max.fill"
        case .mask: return "theatermask.and.paintbrush.fill"
        case .toner: return "sparkles"
        }
    }
}

// MARK: - Skin Type

enum SkinType: String, Codable, CaseIterable {
    case oily = "Oily"
    case dry = "Dry"
    case combination = "Combination"
    case sensitive = "Sensitive"
    case normal = "Normal"
}

// MARK: - API Response Wrapper

struct ProductResponse: Codable {
    let products: [Product]
    let totalCount: Int
}
