import Foundation

// MARK: - Loading State

/// Generic enum to represent async loading states across the app.
/// Follows a predictable pattern: idle → loading → success/error
enum LoadingState<T: Equatable>: Equatable {
    case idle
    case loading
    case success(T)
    case error(String)
    
    /// Convenience check for loading state
    var isLoading: Bool {
        if case .loading = self { return true }
        return false
    }
    
    /// Extract the success value if available
    var value: T? {
        if case .success(let data) = self { return data }
        return nil
    }
    
    /// Extract error message if in error state
    var errorMessage: String? {
        if case .error(let message) = self { return message }
        return nil
    }
}
