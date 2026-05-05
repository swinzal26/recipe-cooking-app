//
//  RecipePage.swift
//  A4
//
//  Created by Swinzal Taneja on 02/05/26.
//

import SwiftUI

struct RecipePage: View {
    let recipe: Recipe
    @ObservedObject private var bookmarkManager = BookmarkManager.shared
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ScrollView {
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
                            .overlay(Image(systemName: "fork.knife")
                                .font(.system(size: 48))
                                .foregroundColor(.chefSubtext))
                    @unknown default:
                        EmptyView()
                    }
                }
                .frame(height: 280)
                .clipped()

                VStack(alignment: .leading, spacing: 16) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text(recipe.name)
                            .font(.system(size: 26, weight: .bold))
                            .foregroundColor(.chefText)

                        HStack(spacing: 12) {
                            Label(String(format: "%.1f", recipe.rating), systemImage: "star.fill")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(.chefAccent)

                            Text("•").foregroundColor(.chefSubtext)

                            Text(recipe.difficulty)
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.white)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 4)
                                .background(difficultyColor(recipe.difficulty).opacity(0.25))
                                .overlay(Capsule().stroke(difficultyColor(recipe.difficulty).opacity(0.6), lineWidth: 1))
                                .clipShape(Capsule())
                        }
                    }

                    Divider().background(Color.chefPill)

                    VStack(alignment: .leading, spacing: 8) {
                        Text("About this Recipe")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.chefAccent)

                        Text(recipe.description)
                            .font(.system(size: 15))
                            .foregroundColor(.chefSubtext)
                            .lineSpacing(5)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
                .padding(20)
            }
        }
        .background(Color.chefBackground.ignoresSafeArea())
        .navigationBarBackButtonHidden(true)
        .toolbar {
            // EC #1: Custom back button
            ToolbarItem(placement: .navigationBarLeading) {
                Button { dismiss() } label: {
                    HStack(spacing: 4) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 14, weight: .semibold))
                        Text("Back")
                            .font(.system(size: 16, weight: .medium))
                    }
                    .foregroundColor(.chefAccent)
                }
            }
            // Part V: Bookmark button
            ToolbarItem(placement: .navigationBarTrailing) {
                Button { bookmarkManager.toggleBookmark(for: recipe) } label: {
                    Image(systemName: bookmarkManager.isBookmarked(recipe) ? "bookmark.fill" : "bookmark")
                        .foregroundColor(.chefAccent)
                        .font(.system(size: 18))
                }
            }
        }
        .onAppear {
            bookmarkManager.loadBookmarks()
        }
    }

    private func difficultyColor(_ difficulty: String) -> Color {
        switch difficulty {
        case "Beginner": return .green
        case "Intermediate": return .chefAccent
        case "Advanced": return .red
        default: return .chefSubtext
        }
    }
}
