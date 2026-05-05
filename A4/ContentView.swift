//
//  ContentView.swift
//  A4
//
//  Created by Swinzal Taneja on 02/05/26.
//

import SwiftUI

struct ContentView: View {
    @ObservedObject private var bookmarkManager = BookmarkManager.shared
    @State private var recipes: [Recipe] = Recipe.dummyData

    // EC #2: Stacking filters — Set instead of single value
    @State private var selectedDifficulties: Set<String> = ["All"]
    private let difficulties: [String] = ["All", "Beginner", "Intermediate", "Advanced"]

    var filteredRecipes: [Recipe] {
        if selectedDifficulties.contains("All") { return recipes }
        return recipes.filter { selectedDifficulties.contains($0.difficulty) }
    }

    let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]

    var body: some View {
        NavigationView {
            // EC #3: Nested collection views — filters scroll with recipes
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {

                    // Header
                    HStack {
                        Text("ChefOS")
                            .font(.system(size: 32, weight: .bold))
                            .foregroundColor(.chefText)
                        Spacer()
                        // EC #4: Navigate to bookmarks page
                        NavigationLink(destination: BookmarksPage(allRecipes: recipes)) {
                            Image(systemName: "bookmark.fill")
                                .font(.system(size: 20))
                                .foregroundColor(.chefAccent)
                                .padding(8)
                                .background(Color.chefCard)
                                .clipShape(Circle())
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 16)
                    .padding(.bottom, 12)

                    // Filter pills
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 10) {
                            ForEach(difficulties, id: \.self) { difficulty in
                                Button {
                                    toggleDifficulty(difficulty)
                                } label: {
                                    Text(difficulty)
                                        .font(.system(size: 13, weight: .semibold))
                                        .foregroundColor(isSelected(difficulty) ? .black : .chefText)
                                        .padding(.horizontal, 16)
                                        .padding(.vertical, 8)
                                        .background(
                                            Capsule()
                                                .fill(isSelected(difficulty) ? Color.chefAccent : Color.chefPill)
                                        )
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                        .padding(.horizontal, 16)
                    }
                    .padding(.bottom, 16)

                    // Recipe grid
                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(filteredRecipes) { recipe in
                            NavigationLink(destination: RecipePage(recipe: recipe)) {
                                RecipeCell(recipe: recipe)
                                    .frame(width: (UIScreen.main.bounds.width - 44) / 2)
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.bottom, 24)
                }
            }
            .background(Color.chefBackground.ignoresSafeArea())
            .navigationBarHidden(true)
        }
        .preferredColorScheme(.dark)
        .task {
            await loadRecipes()
        }
        .onAppear {
            bookmarkManager.loadBookmarks()
        }
    }

    private func isSelected(_ difficulty: String) -> Bool {
        selectedDifficulties.contains(difficulty)
    }

    // EC #2: Stacking filters logic
    private func toggleDifficulty(_ difficulty: String) {
        if difficulty == "All" {
            selectedDifficulties = ["All"]
        } else {
            selectedDifficulties.remove("All")
            if selectedDifficulties.contains(difficulty) {
                selectedDifficulties.remove(difficulty)
                if selectedDifficulties.isEmpty { selectedDifficulties = ["All"] }
            } else {
                selectedDifficulties.insert(difficulty)
            }
        }
    }

    @MainActor
    private func loadRecipes() async {
        do {
            recipes = try await NetworkManager.shared.fetchRecipes()
        } catch {
            recipes = Recipe.dummyData
        }
    }
}
