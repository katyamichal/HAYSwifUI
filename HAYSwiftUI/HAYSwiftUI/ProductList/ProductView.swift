//
//  ProductView.swift
//  HAYSwiftUI
//
//  Created by Катя on 06.08.2025.
//

import SwiftUI

private enum Constants {
    enum Title {
        static let font: Font = .system(size: 14, weight: .light)
    }
    
    static let spacing: CGFloat = 8.0
    static let horizontalPadding: CGFloat = 16.0
}

public struct ProductView: View {
    
    private let product: ProductListModel
    
    
    init(_ product: ProductListModel) {
        self.product = product
    }
    
    public var body: some View {
        Group {
            productContent
        }
        .frame(maxWidth: .infinity)
    }
}

private extension ProductView {
    var productContent: some View {
        ZStack {
            VStack {
                createImageView()
                infoView
            }
        }
    }
    
    var infoView: some View {
        HStack {
            VStack(alignment: .leading) {
                HStack(alignment: .top) {
                    Text(product.productName)
                        .font(Constants.Title.font)
                        .foregroundStyle(.primary)
                        .lineLimit(1)
                }
                
                .padding(.vertical, 2)
                .layoutPriority(1.0)
                
                Text("$" + "\(product.price)")
                    .font(Constants.Title.font)
                    .foregroundStyle(.primary)
                    .lineLimit(1)
            }

            Spacer()
        }
        .padding(.vertical, 10)
        .padding(.horizontal, 12)
    }
    
    func createImageView() -> some View {
        Image.init("\(product.image)", bundle: .main)
            .resizable()
            .scaledToFit()
    }
}
