//
//  ContentView.swift
//  HAYSwiftUI
//
//  Created by Катя on 06.08.2025.
//

import SwiftUI


public struct ProductListView: View {
    @StateObject var viewModel: ProductListViewModel
    
    init(viewModel: ProductListViewModel) {
        self._viewModel = StateObject(wrappedValue: viewModel)
    }
    
    public var body: some View {
        ScrollView {
            products
        }
      
        .onFirstAppear {
            viewModel.action.send(.viewDidAppear)
        }
    }
}

private extension ProductListView {
    var products: some View {
        Group {
            LazyVGrid(columns: [
                GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
                    ForEach(viewModel.state.products, id: \.id) {
                        createProductView(product: $0)
                    }
                }
        }
        .padding(.vertical, 10)
        
    }
}

private extension ProductListView {
    func createProductView(product: ProductListModel) -> some View {
        ProductView(product)
    }
}
