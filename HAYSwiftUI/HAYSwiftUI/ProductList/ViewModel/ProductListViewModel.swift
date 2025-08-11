//
//  ProductListViewModel.swift
//  HAYSwiftUI
//
//  Created by Катя on 06.08.2025.
//

import Foundation
import Combine

public final class ProductListViewModel: ObservableObject {
    
    @Published private(set) var state: State = State()
    let action = PassthroughSubject<Action, Never>()
    
    private var store = Set<AnyCancellable>()
    private let service: ProductListService
    
    init(service: ProductListService) {
        self.service = service
        setupSubscription()
    }
}

private extension ProductListViewModel {
    func didChange(_ action: Action) {
        switch action {
        case .viewDidAppear:
            performRequest()
        }
    }
    
    func setupSubscription() {
        action
            .sink(receiveValue: { [unowned self] in
                self.didChange($0)
            })
            .store(in: &store)
    }
    
    func performRequest() {
        Task { @MainActor [unowned self] in
            do {
                let data = try await formRequest()
                state.products = data
            } catch {
                print("Error: \(error)")
            }
        }
        
    }
    
    func formRequest(page: Int = 0) async throws -> [ProductListModel] {
        let request = ProductsRequestModel(search: "", type: state.selectedFilter, pageSize: 10, pageNumber: page)
        return try await service.loadProducts(with: request)
    }
}
