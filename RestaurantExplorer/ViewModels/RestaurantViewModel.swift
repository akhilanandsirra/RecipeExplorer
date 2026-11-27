//
//  RestaurantViewModel.swift
//  RestaurantExplorer
//
//  Created by Akhil Anand Sirra on 26/11/26.
//


import Foundation
import Combine

@MainActor
final class RestaurantViewModel: ObservableObject {

    @Published private(set) var restaurants: [Restaurant] = []
    @Published private(set) var isLoading = false
    @Published private(set) var errorMessage: String?

    private let networkService: NetworkServiceProtocol

    private let endPoint = "https://dummyjson.com/recipes"

    init(networkService: NetworkServiceProtocol) {
        self.networkService = networkService
    }

    func fetchRestaurants() async {

        guard !isLoading else { return }

        isLoading = true
        errorMessage = nil

        defer {
            isLoading = false
        }

        do {
            let response = try await networkService.getData(for: RestaurantResponse.self,endPoint: endPoint)

            try Task.checkCancellation()

            restaurants = response.recipes

        } catch {
            guard !Task.isCancelled else { return }

            errorMessage = error.localizedDescription
        }
    }
}
