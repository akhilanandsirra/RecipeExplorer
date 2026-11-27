//
//  RestaurantRowView.swift
//  RestaurantExplorer
//
//  Created by Akhil Anand Sirra on 26/11/26.
//


import SwiftUI

struct RestaurantRowView: View {

    let restaurant: Restaurant

    var body: some View {

        HStack(spacing: 12) {

            AsyncImage(url: URL(string: restaurant.image)) { phase in

                switch phase {
                case .empty:
                    ProgressView()

                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()

                case .failure:
                    Image(systemName: "photo")
                        .foregroundStyle(.secondary)

                @unknown default:
                    EmptyView()
                }
            }
            .frame(width: 100, height: 100)
            .background(Color.gray.opacity(0.1))
            .clipShape(RoundedRectangle(cornerRadius: 8))

            VStack(alignment: .leading, spacing: 8) {

                Text(restaurant.name)
                    .font(.headline)

                Text(restaurant.cuisine)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                HStack(spacing: 6) {

                    Image(systemName: "star.fill")
                        .foregroundStyle(.orange)

                    Text(restaurant.rating.formatted())

                    Text("|")

                    Text("\(restaurant.totalTime) min")
                }
                .font(.caption)
                .foregroundStyle(.secondary)
            }

            Spacer()
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    RestaurantRowView(restaurant: .mock)
        .padding()
}
