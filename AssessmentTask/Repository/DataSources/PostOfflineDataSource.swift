//
//  PostOfflineDataSource.swift
//  AssessmentTask
//
//  Created by M. Zaheer  on 4/30/26.
//

import Foundation

final class PostOfflineDataSource {
    private let realmManager: RealmManaging
    
    init(realmManager: RealmManaging) {
        self.realmManager = realmManager
    }
    
    // Persisting posts in realm db
    func savePosts(_ posts: [Post]) {
        realmManager.saveOrUpdate(posts: posts)
    }
    
    // Retrieve cached posts from realm db
    func getCachedPosts() -> [Post] {
        realmManager.fetchAllPosts()
    }
    
    // Get all favourite posts
    func fetchAllFavoritsPost() -> [Post] {
        realmManager.fetchFavoritePosts()
    }
    
    // Switching favorite status true/false
    func toggleFavorite(postId: Int) {
        realmManager.toggleFavorite(postId: postId)
    }
    
    // Removing post from favorites list
    func removePostFromFavorites(postId: Int) {
        realmManager.removeFavorite(postId: postId)
    }
}
