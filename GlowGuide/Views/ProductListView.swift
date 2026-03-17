import SwiftUI

// MARK: - Product List View

struct ProductListView: View {
    
    @StateObject private var viewModel = ProductListViewModel()
    
    var body: some View {
        NavigationStack {
            Group {
                switch viewModel.state {
                case .idle:
                    Color.clear.onAppear {
                        Task { await viewModel.loadProducts() }
                    }
                    
                case .loading:
                    LoadingView(message: "Discovering products...")
                    
                case .error(let message):
                    ErrorView(message: message) {
                        Task { await viewModel.retry() }
                    }
                    
                case .success:
                    productListContent
                }
            }
            .navigationTitle("GlowGuide")
            .searchable(
                text: $viewModel.searchText,
                prompt: "Search products, brands, ingredients..."
            )
        }
    }
    
    // MARK: - Product List Content
    
    @ViewBuilder
    private var productListContent: some View {
        if viewModel.filteredProducts.isEmpty {
            VStack {
                FilterBar(
                    selectedCategory: $viewModel.selectedCategory,
                    selectedSkinType: $viewModel.selectedSkinType
                )
                .padding(.top, 8)
                
                EmptyStateView(
                    icon: "sparkle.magnifyingglass",
                    title: "No products found",
                    message: "Try a different search term or clear your filters.",
                    actionTitle: "Clear Filters",
                    action: { viewModel.clearFilters() }
                )
            }
        } else {
            ScrollView {
                LazyVStack(spacing: 0) {
                    // Filter bar
                    FilterBar(
                        selectedCategory: $viewModel.selectedCategory,
                        selectedSkinType: $viewModel.selectedSkinType
                    )
                    .padding(.vertical, 8)
                    
                    // Results count
                    HStack {
                        Text("\(viewModel.filteredProducts.count) products")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        
                        Spacer()
                        
                        if viewModel.hasActiveFilters {
                            Button("Clear all") {
                                viewModel.clearFilters()
                            }
                            .font(.caption)
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.bottom, 8)
                    
                    // Product cards
                    ForEach(viewModel.filteredProducts) { product in
                        NavigationLink(destination: ProductDetailView(product: product)) {
                            ProductCard(product: product)
                                .padding(.horizontal, 16)
                                .padding(.vertical, 4)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.bottom, 20)
            }
            .refreshable {
                await viewModel.loadProducts()
            }
        }
    }
}

// MARK: - Preview

#Preview {
    ProductListView()
}
