//
//  BookmarkManager.swift
//  A3
//
//  Created by Swinzal Taneja on 02/05/26.
//

import Foundation
import Combine

class BookmarkManager: ObservableObject {
    static let shared = BookmarkManager()

    @Published var bookmarkedRecipeIds: Set<UUID> = []
    private let userDefaultsKey = "bookmarkedRecipeIds"

    private init() {
        loadBookmarks()
    }

    func saveBookmarks() {
        let uuidStrings = bookmarkedRecipeIds.map { $0.uuidString }
        UserDefaults.standard.set(uuidStrings, forKey: userDefaultsKey)
    }

    func loadBookmarks() {
        if let uuidStrings = UserDefaults.standard.array(forKey: userDefaultsKey) as? [String] {
            bookmarkedRecipeIds = Set(uuidStrings.compactMap { UUID(uuidString: $0) })
        }
    }

    func toggleBookmark(for recipe: Recipe) {
        guard let id = recipe.id else { return }
        if bookmarkedRecipeIds.contains(id) {
            bookmarkedRecipeIds.remove(id)
        } else {
            bookmarkedRecipeIds.insert(id)
        }
        saveBookmarks()
    }

    func isBookmarked(_ recipe: Recipe) -> Bool {
        guard let id = recipe.id else { return false }
        return bookmarkedRecipeIds.contains(id)
    }
}
