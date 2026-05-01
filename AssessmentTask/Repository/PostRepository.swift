//
//  PostRepository.swift
//  AssessmentTask
//
//  Created by M. Zaheer  on 4/30/26.
//
import RxSwift
import RxRelay

class PostRepository: PostFetachableProtocol, FavoriteManagableProtocol {
    let remoteDataSoruce : PostOnlineDataSource
    let offlineDataSource: PostOfflineDataSource
    let postsRelay = BehaviorRelay<[Post]>(value: [])
    let favoritesRelay = BehaviorRelay<[Post]>(value: [])
    
    init(remoteDataSoruce: PostOnlineDataSource, offlineDataSource: PostOfflineDataSource) {
        self.remoteDataSoruce = remoteDataSoruce
        self.offlineDataSource = offlineDataSource
    }
       
    // MARK: - getPostsFromAPI
    // Fetching posts from network & fall back to cache in case offline
    func getPostsFromAPI() -> Observable<[Post]> {
        let response = remoteDataSoruce.fetchPostsFromAPI()
            .do(onNext: { [weak self] posts in
                // save the post in realm
                self?.offlineDataSource.savePosts(posts)
                // syncing the posts persistance on each fetch
                self?.refreshFromCache()
            }, onError: { [weak self] _ in
                print("Error fetching posts...")
                self?.refreshFromCache()
            })
            .catchAndReturn(offlineDataSource.getCachedPosts())
            .flatMapLatest { [weak self] posts -> Observable<[Post]> in
                guard let self else { return .just([]) }
                return self.postsRelay.asObservable()
            }
        return response
    }

    // MARK: - getFavoritePosts
    // Returning observable list of favorites
    func getFavoritePosts() -> Observable<[Post]> {
        self.refreshFromCache()
        return favoritesRelay.asObservable()
    }
    
    // MARK: - toggleFavoritePosts
    // Toggle favorite and pushing updates in streams
    func toggleFavoritePosts(_ post: Post) {
        offlineDataSource.toggleFavorite(postId: post.id)
        refreshFromCache()
    }

    // MARK: - removeFavouritePost
    // Removing post from favorites and refreshing streams
    func removeFavouritePost(_ post: Post) {
        offlineDataSource.removePostFromFavorites(postId: post.id)
        refreshFromCache()
    }
   
    // MARK: - refreshFromCache
    private func refreshFromCache() {
        postsRelay.accept(offlineDataSource.getCachedPosts())
        favoritesRelay.accept(offlineDataSource.fetchAllFavoritsPost())
    }
}
