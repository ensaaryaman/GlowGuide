import Foundation

// MARK: - API Error

enum APIError: LocalizedError {
    case invalidURL
    case networkError(Error)
    case decodingError(Error)
    case serverError(Int)
    case noData
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL. Please try again."
        case .networkError(let error):
            return "Network error: \(error.localizedDescription)"
        case .decodingError:
            return "Failed to process server response."
        case .serverError(let code):
            return "Server error (code: \(code)). Please try later."
        case .noData:
            return "No data received from server."
        }
    }
}

// MARK: - API Service Protocol

/// Protocol for dependency injection and testability
protocol ProductServiceProtocol {
    func fetchProducts() async throws -> [Product]
    func fetchProduct(by id: Int) async throws -> Product
}

// MARK: - API Service Implementation

final class ProductService: ProductServiceProtocol {
    
    static let shared = ProductService()
    
    private let baseURL = "https://api.example.com/v1" // Replace with real API
    private let session: URLSession
    private let decoder: JSONDecoder
    
    init(session: URLSession = .shared) {
        self.session = session
        self.decoder = JSONDecoder()
        self.decoder.keyDecodingStrategy = .convertFromSnakeCase
    }
    
    /// Fetch all products from the API
    func fetchProducts() async throws -> [Product] {
        // NOTE: Using mock data since we don't have a live backend.
        // In production, this would be:
        // let url = URL(string: "\(baseURL)/products")!
        // let (data, response) = try await session.data(from: url)
        // try validateResponse(response)
        // return try decoder.decode(ProductResponse.self, from: data).products
        
        // Simulate network delay
        try await Task.sleep(nanoseconds: 1_000_000_000)
        return Product.mockProducts
    }
    
    /// Fetch a single product by ID
    func fetchProduct(by id: Int) async throws -> Product {
        // Simulated API call
        try await Task.sleep(nanoseconds: 500_000_000)
        
        guard let product = Product.mockProducts.first(where: { $0.id == id }) else {
            throw APIError.noData
        }
        return product
    }
    
    // MARK: - Private Helpers
    
    /// Validate HTTP response status code
    private func validateResponse(_ response: URLResponse) throws {
        guard let httpResponse = response as? HTTPURLResponse else {
            throw APIError.noData
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            throw APIError.serverError(httpResponse.statusCode)
        }
    }
}

// MARK: - Mock Data

extension Product {
    
    static let mockProducts: [Product] = [
        Product(
            id: 1,
            name: "Hydra Boost Gel Cream",
            brand: "GlowLab",
            category: .moisturizer,
            description: "A lightweight gel-cream that delivers 72-hour hydration with hyaluronic acid. Absorbs quickly without leaving a greasy residue. Perfect for daily use under makeup or sunscreen.",
            price: 28.99,
            rating: 4.7,
            reviewCount: 1243,
            imageURL: "moisturizer_01",
            ingredients: ["Hyaluronic Acid", "Glycerin", "Niacinamide", "Aloe Vera", "Vitamin E"],
            skinTypes: [.oily, .combination, .normal],
            isFavorite: false
        ),
        Product(
            id: 2,
            name: "Vitamin C Brightening Serum",
            brand: "SkinRevive",
            category: .serum,
            description: "A potent 15% Vitamin C serum that targets dark spots, uneven skin tone, and fine lines. Formulated with ferulic acid for enhanced stability and efficacy.",
            price: 42.50,
            rating: 4.8,
            reviewCount: 892,
            imageURL: "serum_01",
            ingredients: ["Vitamin C (15%)", "Ferulic Acid", "Vitamin E", "Hyaluronic Acid"],
            skinTypes: [.normal, .dry, .combination],
            isFavorite: true
        ),
        Product(
            id: 3,
            name: "Gentle Foam Cleanser",
            brand: "PureSkin",
            category: .cleanser,
            description: "A pH-balanced foaming cleanser that removes impurities without stripping the skin. Enriched with ceramides to maintain the skin barrier while cleansing.",
            price: 18.00,
            rating: 4.5,
            reviewCount: 2105,
            imageURL: "cleanser_01",
            ingredients: ["Ceramides", "Green Tea Extract", "Centella Asiatica", "Panthenol"],
            skinTypes: [.sensitive, .dry, .normal],
            isFavorite: false
        ),
        Product(
            id: 4,
            name: "Daily UV Shield SPF 50+",
            brand: "SunGuard",
            category: .sunscreen,
            description: "A broad-spectrum SPF 50+ sunscreen with a weightless, invisible finish. No white cast, water-resistant for up to 80 minutes. Ideal for all skin tones.",
            price: 24.99,
            rating: 4.9,
            reviewCount: 3420,
            imageURL: "sunscreen_01",
            ingredients: ["Zinc Oxide", "Niacinamide", "Centella Asiatica", "Squalane"],
            skinTypes: [.oily, .dry, .combination, .sensitive, .normal],
            isFavorite: true
        ),
        Product(
            id: 5,
            name: "Clay Detox Purifying Mask",
            brand: "EarthGlow",
            category: .mask,
            description: "A deep-cleansing clay mask that draws out impurities and excess oil. Kaolin and bentonite clay work together to minimize pores and leave skin feeling refreshed.",
            price: 22.00,
            rating: 4.3,
            reviewCount: 567,
            imageURL: "mask_01",
            ingredients: ["Kaolin Clay", "Bentonite Clay", "Tea Tree Oil", "Witch Hazel", "Aloe Vera"],
            skinTypes: [.oily, .combination],
            isFavorite: false
        ),
        Product(
            id: 6,
            name: "Rose Water Balancing Toner",
            brand: "FloraBeauty",
            category: .toner,
            description: "A soothing alcohol-free toner infused with real rose water and witch hazel. Balances pH, tightens pores, and prepares skin for the next steps in your routine.",
            price: 16.50,
            rating: 4.6,
            reviewCount: 789,
            imageURL: "toner_01",
            ingredients: ["Rose Water", "Witch Hazel", "Glycerin", "Chamomile Extract"],
            skinTypes: [.sensitive, .normal, .dry],
            isFavorite: false
        ),
        Product(
            id: 7,
            name: "Retinol Night Renewal Serum",
            brand: "AgelessPro",
            category: .serum,
            description: "An advanced 0.5% retinol serum designed for overnight skin renewal. Reduces wrinkles, improves texture, and boosts collagen production while you sleep.",
            price: 54.99,
            rating: 4.4,
            reviewCount: 634,
            imageURL: "serum_02",
            ingredients: ["Retinol (0.5%)", "Squalane", "Peptides", "Jojoba Oil", "Vitamin E"],
            skinTypes: [.normal, .combination, .dry],
            isFavorite: false
        ),
        Product(
            id: 8,
            name: "Micellar Cleansing Water",
            brand: "PureSkin",
            category: .cleanser,
            description: "A no-rinse micellar water that gently removes makeup, dirt, and oil in one step. Micelle technology lifts impurities without rubbing or irritation.",
            price: 14.99,
            rating: 4.6,
            reviewCount: 1876,
            imageURL: "cleanser_02",
            ingredients: ["Micelles", "Panthenol", "Cucumber Extract", "Glycerin"],
            skinTypes: [.sensitive, .dry, .normal, .combination],
            isFavorite: false
        )
    ]
}
