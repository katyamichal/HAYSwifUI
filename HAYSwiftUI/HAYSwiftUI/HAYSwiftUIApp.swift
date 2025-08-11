//
//  HAYSwiftUIApp.swift
//  HAYSwiftUI
//
//  Created by Катя on 06.08.2025.
//

import SwiftUI

@main
struct HAYSwiftUIApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                ProductListView(viewModel: ProductListViewModel(service: ProductListServiceImp(networkService: HayServiceImp()))
                )
            }
        }
    }
}
