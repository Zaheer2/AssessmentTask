//
//  Post.swift
//  AssessmentTask
//
//  Created by M. Zaheer  on 4/30/26.
//

import RxSwift
protocol PostFetachableProtocol {
    func getPostsFromAPI() -> Observable<[Post]>
    func toggleFavoritePosts(_ post: Post)
}
protocol FavoriteManagableProtocol {
    func getFavoritePosts() -> Observable<[Post]>
    func removeFavouritePost(_ post: Post)
}
