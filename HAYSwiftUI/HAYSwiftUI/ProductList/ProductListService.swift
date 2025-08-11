//
//  ProductListService.swift
//  HAYSwiftUI
//
//  Created by Катя on 06.08.2025.
//

import Foundation
protocol ProductListService {
    func loadProducts(with request: ProductsRequestModel) async throws -> [ProductListModel]
    // save ( with id or batch)
}

final class ProductListServiceImp: ProductListService {
    // data storage
    
    // network service
    private let networkService: HayService
    
    
    init(networkService: HayService) {
        self.networkService = networkService
    }
    // network service
    
    func loadProducts(with request: ProductsRequestModel) async throws -> [ProductListModel] {
        try await networkService.fetchProducts(with: request).map { ProductListModel(from: $0) }
    }
}
