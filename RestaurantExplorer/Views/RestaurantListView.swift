//
//  RestaurantListView.swift
//  RestaurantExplorer
//
//  Created by Akhil Anand Sirra on 26/11/26.
//


import SwiftUI

struct RestaurantListView: View {

    @StateObject private var viewModel = RestaurantViewModel(networkService: NetworkService())

    var body: some View {

        NavigationStack {

            Group {

                if viewModel.isLoading &&
                    viewModel.restaurants.isEmpty {

                    ProgressView("Loading restaurants...")

                } else if let error = viewModel.errorMessage,
                          viewModel.restaurants.isEmpty {

                    VStack(spacing: 16) {

                        Text(error)
                            .foregroundStyle(.secondary)

                        Button("Retry") {
                            Task {
                                await viewModel.fetchRestaurants()
                            }
                        }
                        .buttonStyle(.borderedProminent)
                    }

                } else if viewModel.restaurants.isEmpty {

                    ContentUnavailableView(
                        "No Restaurants",
                        systemImage: "fork.knife"
                    )

                } else {

                    List(viewModel.restaurants) { restaurant in

                        RestaurantRowView(
                            restaurant: restaurant
                        )
                    }
                    .listStyle(.plain)
                    .refreshable {
                        await viewModel.fetchRestaurants()
                    }
                }
            }
            .navigationTitle("Discover")
        }
        .task {
            await viewModel.fetchRestaurants()
        }
    }
}

#Preview {
    RestaurantListView()
}
