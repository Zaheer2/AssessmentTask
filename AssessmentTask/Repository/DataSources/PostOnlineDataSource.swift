//
//  PostRemoteDataSource.swift
//  AssessmentTask
//
//  Created by M. Zaheer  on 4/30/26.
//
import RxSwift

class PostOnlineDataSource {
    let networkManager: NetworkManager
    
    init(networkManager: NetworkManager) {
        self.networkManager = networkManager
    }
    
    // Fetch remote posts when online
    func fetchPostsFromAPI() -> RxSwift.Observable<[Post]> {
        networkManager.request(route: PostsAPIRouter.posts)
    }
}
