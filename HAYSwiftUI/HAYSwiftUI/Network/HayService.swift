//
//  HayService.swift
//  HAYSwiftUI
//
//  Created by Катя on 06.08.2025.
//

import Foundation

protocol HayService {
    func fetchProducts(with request: ProductsRequestModel) async throws -> [Product]
}

final class HayServiceImp: HayService {
    
    private let jsonDecoder: JSONDecoder
    private let bundle: Bundle

    init(jsonDecoder: JSONDecoder = JSONDecoder(), bundle: Bundle = .main) {
        self.jsonDecoder = jsonDecoder
        self.bundle = bundle
    }

    func fetchProducts(with request: ProductsRequestModel) async throws -> [Product] {
        let filename: String
        switch request.type {
        case .hot:
            filename = "HotProducts"
        case .sale:
            filename = "SaleProducts"
        }

        guard let url = bundle.url(forResource: filename, withExtension: "json") else {
            throw NSError(
                domain: "ProductsService",
                code: 404,
                userInfo: [NSLocalizedDescriptionKey: "\(filename).json file not found in bundle."]
            )
        }

        let decoder = self.jsonDecoder

        let products = try await Task.detached(priority: .userInitiated) {
            let data = try Data(contentsOf: url)
            let decoded = try decoder.decode(Products.self, from: data)
            return decoded.products
        }.value

        return products
    }

}

