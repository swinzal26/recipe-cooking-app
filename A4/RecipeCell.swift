//
//  RecipeCell.swift
//  A3
//
//  Created by Swinzal Taneja on 02/05/26.
//

import SwiftUI

struct RecipeCell: View {
    let recipe: Recipe
    @ObservedObject private var bookmarkManager = BookmarkManager.shared

    var body: some View {
        ZStack(alignment: .topTrailing) {
            VStack(alignment: .leading, spacing: 0) {
                AsyncImage(url: URL(string: recipe.imageUrl)) { phase in
                    switch phase {
                    case .empty:
                        Rectangle()
                            .fill(Color.chefPill)
                            .overlay(ProgressView().tint(.white))
                    case .success(let image):
                        image.resizable().scaledToFill()
                    case .failure:
                        Rectangle()
                            .fill(Color.chefPill)
                            .overlay(Image(systemName: "fork.knife").foregroundColor(.chefSubtext))
                    @unknown default:
                        EmptyView()
                    }
                }
                .frame(height: 120)
                .clipped()
                .cornerRadius(12, corners: [.topLeft, .topRight])

                VStack(alignment: .leading, spacing: 4) {
                    Text(recipe.name)
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(.chefText)
                        .lineLimit(2)

                    HStack(spacing: 4) {
                        Image(systemName: "star.fill")
                            .foregroundColor(.chefAccent)
                            .font(.system(size: 10))
                        Text(String(format: "%.1f", recipe.rating))
                            .font(.system(size: 11))
                            .foregroundColor(.chefSubtext)
                        Spacer()
                        Text(recipe.difficulty)
                            .font(.system(size: 10, weight: .medium))
                            .foregroundColor(.chefAccent)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(Color.chefAccent.opacity(0.15))
                            .cornerRadius(4)
                    }
                }
                .padding(.horizontal, 10)
                .padding(.vertical, 8)
            }
            .background(Color.chefCard)
            .cornerRadius(12)
            .shadow(color: .black.opacity(0.3), radius: 6, x: 0, y: 3)

            if bookmarkManager.isBookmarked(recipe) {
                Image(systemName: "bookmark.fill")
                    .foregroundColor(.chefAccent)
                    .font(.system(size: 16, weight: .semibold))
                    .padding(8)
            }
        }
        .frame(height: 216)
    }
}

// MARK: - Corner radius helper

extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}
