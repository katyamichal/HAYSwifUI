//
//  ProductListViewModel.State.swift
//  HAYSwiftUI
//
//  Created by Катя on 11.08.2025.
//

import Foundation
extension ProductListViewModel {
    struct State {
        var products: [ProductListModel]
        var selectedFilter: ProductsFilterOptions
        
        init(products: [ProductListModel] = [], selectedFilter: ProductsFilterOptions = .hot) {
            self.products = products
            self.selectedFilter = selectedFilter
        }
    }
}

extension ProductListViewModel.State {
    var headerTitle: String {
        // Enum
        "Products"
    }
}
