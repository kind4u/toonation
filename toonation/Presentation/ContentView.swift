import SwiftUI

struct ContentView: View {

    @State private var viewModel: ProductListViewModel

    init(viewModel: ProductListViewModel) {
        self._viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading {
                    skeletonListView
                } else if let error = viewModel.errorMessage {
                    errorView(message: error)
                } else {
                    productListView
                }
            }
            .navigationTitle("Toonation")
        }
        .task {
            await viewModel.fetchProducts()
        }
    }

    
    // MARK: Subviews
    private var productListView: some View {
        List(viewModel.products, id: \.id) { product in
            ProductRow(product: product)
                .listRowSeparator(.hidden)
                .listRowInsets(EdgeInsets())
        }
        .listStyle(.plain)
    }

    private var skeletonListView: some View {
        List(0..<3, id: \.self) { _ in
            SkeletonRow()
                .listRowSeparator(.hidden)
                .listRowInsets(EdgeInsets())
        }
        .listStyle(.plain)
        .allowsHitTesting(false)
    }

    private func errorView(message: String) -> some View {
        VStack(spacing: 12) {
            Text("오류 발생")
                .font(.headline)
            Text(message)
                .font(.caption)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
            Button("다시 시도") {
                Task { await viewModel.fetchProducts() }
            }
        }
        .padding()
    }
}

// MARK: Product Row
private struct ProductRow: View {

    let product: Product

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                AsyncImage(url: URL(string: product.thumbnail)) { phase in
                    switch phase {
                    case .empty:
                        ProgressView()
                            .frame(width: 60, height: 60)
                    case .success(let image):
                        image.resizable().scaledToFill()
                            .frame(width: 60, height: 60)
                    case .failure:
                        Image(systemName: "xmark.circle")
                            .foregroundStyle(.secondary)
                            .frame(width: 60, height: 60)
                    @unknown default:
                        EmptyView()
                    }
                }
                .clipShape(Circle())
                .background(Circle().fill(Color.gray.opacity(0.2)))
                .overlay(Circle().stroke(Color.black, lineWidth: 1))

                Spacer()

                VStack(alignment: .trailing, spacing: 4) {
                    Text("ID : \(product.id)")
                        .font(.caption)
                        .foregroundStyle(.secondary)

                    Text(product.title)
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .lineLimit(2)
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 8)

            Divider()
                .background(Color.gray)
                .padding(.vertical, 8)
        }
    }
}

// MARK: Skeleton Row
private struct SkeletonRow: View {

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Circle()
                    .fill(Color.gray.opacity(0.3))
                    .frame(width: 60, height: 60)
                    .shimmer()
                    .overlay(Circle().stroke(Color.black, lineWidth: 1))

                Spacer()

                VStack(alignment: .trailing, spacing: 8) {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color.gray.opacity(0.3))
                        .frame(width: 60, height: 12)
                        .shimmer()

                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color.gray.opacity(0.3))
                        .frame(width: 140, height: 16)
                        .shimmer()
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 8)

            Divider()
                .background(Color.gray)
                .padding(.vertical, 8)
        }
    }
}

// MARK: Shimmer - Skeleton View Animation
private struct ShimmerModifier: ViewModifier {

    @State private var isAnimating = false

    func body(content: Content) -> some View {
        content
            .overlay(
                LinearGradient(
                    colors: [.clear, .white.opacity(0.6), .clear],
                    startPoint: .leading,
                    endPoint: .trailing
                )
                .offset(x: isAnimating ? 300 : -300)
            )
            .clipped()
            .onAppear {
                withAnimation(.linear(duration: 1.5).repeatForever(autoreverses: false)) {
                    isAnimating = true
                }
            }
    }
}

private extension View {
    func shimmer() -> some View {
        modifier(ShimmerModifier())
    }
}


// MARK: Preview
#Preview("ContentView") {
    ContentView(
        viewModel: ProductListViewModel(
            fetchProductsUseCase: FetchProductsUseCase(
                repository: ProductRepository()
            )
        )
    )
}

#Preview("Loading State") {
    NavigationStack {
        List(0..<3, id: \.self) { _ in
            SkeletonRow()
                .listRowSeparator(.hidden)
                .listRowInsets(EdgeInsets())
        }
        .listStyle(.plain)
        .navigationTitle("Toonation")
    }
}

#Preview("Image States") {
    VStack(spacing: 0) {
        ProductRow(product: Product(
            id: 1,
            title: "정상 이미지",
            price: 30,
            thumbnail: "https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/thumbnail.webp"
        ))
        ProductRow(product: Product(
            id: 2,
            title: "Empty(응답 지연)",
            price: 20,
            thumbnail: ""
        ))
        ProductRow(product: Product(
            id: 3,
            title: "Failure Image",
            price: 10,
            thumbnail: "https://example.com/not-found.jpg"
        ))
    }
}
