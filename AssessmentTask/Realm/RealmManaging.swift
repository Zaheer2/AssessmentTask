//
//  RealmManaging.swift
//  AssessmentTask
//
//  Created by M. Zaheer  on 5/1/26.
//

import RealmSwift
protocol RealmManaging {
    func saveOrUpdate(posts: [Post])
    func fetchAllPosts() -> [Post]
    func fetchFavoritePosts() -> [Post]
    func toggleFavorite(postId: Int)
    func removeFavorite(postId: Int)
}

final class RealmManager: RealmManaging {
    private let configuration: Realm.Configuration
    
    init(configuration: Realm.Configuration) {
        self.configuration = configuration
    }

    //MARK: - saveOrUpdate
    func saveOrUpdate(posts: [Post]) {
        do {
            let realm = try Realm(configuration: configuration)
            let existingFavorites = Dictionary(uniqueKeysWithValues: realm.objects(PostObject.self).map {
                ($0.id, $0.isFavorite) } )
            
            let objects = posts.map { post -> PostObject in
                let favorite = existingFavorites[post.id] ?? post.isFavorite
                return PostObject(post: Post(userId: post.userId, id: post.id, title: post.title, body: post.body, isFavorite: favorite))
                
            }
            try realm.write {
                realm.add(objects, update: .modified)
            }
        }
        catch {
            print("Failed saveOrUpdate operation..")
        }
    }
    
    //MARK: - fetchAllPosts
    // For posts listing screen 1
    func fetchAllPosts() -> [Post] {
        do {
            let realm = try Realm(configuration:  configuration)
            return realm.objects(PostObject.self)
                .sorted(byKeyPath: "id", ascending: true)
                .map(\.model)
        }
        catch {
            print("Error fecthing posts..")
            return []
        }
    }
    
    //MARK: - fetchFavoritePosts
    // For favorites screen 2
    func fetchFavoritePosts() -> [Post] {
        do {
            let realm = try Realm(configuration: configuration)
            // Querying favorites, sort by id ascending (optionl) and map to domain models
            return realm.objects(PostObject.self)
                .where { $0.isFavorite == true }
                .sorted(byKeyPath: "id", ascending: true)
                .map(\.model)
        }
        catch {
            return []
        }
    }
    
    //MARK: - toggleFavorite
    // For posts listing screen 1
    func toggleFavorite(postId: Int) {
        do {
            let realm = try Realm(configuration: configuration)
            guard let savedObject = realm.object(ofType: PostObject.self, forPrimaryKey: postId) else { return }
            try realm.write {
                savedObject.isFavorite.toggle()
            }
        }
        catch {
            print("Failed to change toggleFavorite state..")
        }
    }
    
    //MARK: - removeFavorite
    // For favorites screen 2
    func removeFavorite(postId: Int) {
        do {
            let realm = try Realm(configuration: configuration)
            guard let savedObject = realm.object(ofType: PostObject.self, forPrimaryKey: postId) else { return }
            try realm.write {
                savedObject.isFavorite = false
            }
        }
        catch {
            print("Faield to removeFavorite operation..")
        }
    }
    
}

