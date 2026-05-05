//
//  BookmarksPage.swift
//  A4
//
//  Created by Swinzal Taneja on 02/05/26.
//

import SwiftUI

struct BookmarksPage: View {
    @ObservedObject private var bookmarkManager: BookmarkManager = BookmarkManager.shared
    let allRecipes: [Recipe]

    var bookmarkedRecipes: [Recipe] {
        allRecipes.filter { recipe in
            guard let id = recipe.id else { return false }
            return bookmarkManager.bookmarkedRecipeIds.contains(id)
        }
    }

    let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]

    var body: some View {
        ScrollView {
            if bookmarkedRecipes.isEmpty {
                VStack(spacing: 20) {
                    Spacer(minLength: 80)
                    Image(systemName: "bookmark.slash")
                        .font(.system(size: 52))
                        .foregroundColor(.chefSubtext)
                    Text("No Saved Recipes")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(.chefText)
                    Text("Bookmark recipes from their detail pages\nto find them here.")
                        .font(.system(size: 14))
                        .foregroundColor(.chefSubtext)
                        .multilineTextAlignment(.center)
                }
                .frame(maxWidth: .infinity)
                .padding(.horizontal, 20)
            } else {
                LazyVGrid(columns: columns, spacing: 16) {
                    ForEach(bookmarkedRecipes) { recipe in
                        NavigationLink(destination: RecipePage(recipe: recipe)) {
                            RecipeCell(recipe: recipe)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .padding(.horizontal, 16)
                .padding(.top, 16)
            }
        }
        .background(Color.chefBackground.ignoresSafeArea())
        .navigationTitle("Saved Recipes")
        .navigationBarTitleDisplayMode(.large)
        .onAppear {
            bookmarkManager.loadBookmarks()
        }
    }
}
