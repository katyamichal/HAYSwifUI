//
//  ProductListModel.swift
//  HAYSwiftUI
//
//  Created by Катя on 11.08.2025.
//

import Foundation

struct ProductListModel: Identifiable, Decodable {
    let id: Int
    let productName: String
    let price: Int
    let image: String
    
    let imageCollection: [String]
}

extension ProductListModel {
    init(from product: Product) {
        self.id = product.id
        self.productName = product.productName
        self.price = product.price
        self.image = product.image
        self.imageCollection = product.imageCollection
    }
}
