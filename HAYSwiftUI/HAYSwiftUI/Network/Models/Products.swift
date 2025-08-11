//
//  Products.swift
//  HAYSwiftUI
//
//  Created by Катя on 06.08.2025.
//

import Foundation

struct Products: Decodable {
    public let count: Int
    public let products: [Product]
}

struct Product: Identifiable, Decodable {

    let id: Int
    let productName: String
    let description: String
    let price: Int
    let image: String
    let imageCollection: [String]
    let material: String
    let size: String
    let colour: String
    
    enum CodingKeys: String, CodingKey {
        case id
        case productName = "product_name"
        case description
        case price
        case image
        case imageCollection = "image_collection"
        case material
        case size
        case colour
    }
}
