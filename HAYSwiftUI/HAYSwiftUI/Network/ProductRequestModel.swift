//
//  ProductRequestModel.swift
//  HAYSwiftUI
//
//  Created by Катя on 06.08.2025.
//

import Foundation

public struct ProductsRequestModel: Encodable {
    let search: String
    let type: ProductsFilterOptions
    let pageSize: Int
    let pageNumber: Int

    public init(search: String, type: ProductsFilterOptions, pageSize: Int, pageNumber: Int) {
        self.search = search
        self.type = type
        self.pageSize = pageSize
        self.pageNumber = pageNumber
    }
}

public enum ProductsFilterOptions: String, CaseIterable, Hashable, Identifiable, Encodable, Sendable {
    case hot = "hot"
    case sale
    
    public var id: String { self.rawValue }

    public var title: String {
        switch self {
        case .hot:
            "hot"
        case .sale:
            "sale"
        }
    }
}
