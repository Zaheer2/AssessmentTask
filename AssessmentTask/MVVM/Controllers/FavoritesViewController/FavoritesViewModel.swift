//
//  FavoritesViewModel.swift
//  AssessmentTask
//
//  Created by M. Zaheer  on 5/1/26.
//


import Foundation
import RxSwift
import RxCocoa

final class FavoritesViewModel {
    let populateData = PublishRelay<Void>()
    let unfavoritePost = PublishRelay<Post>()

    let favoritesPosts: Observable<[Post]>

    private let repository: FavoriteManagableProtocol
    private let disposeBag = DisposeBag()

    // Wire favorite list loading and remove actions.
    init(repository: FavoriteManagableProtocol) {
        self.repository = repository

        favoritesPosts = populateData
            .flatMapLatest { [repository] _ -> Observable<[Post]> in
                repository.getFavoritePosts()
            }
            .share(replay: 1, scope: .whileConnected)

        unfavoritePost
            .subscribe(onNext: { [weak self] post in
                self?.repository.removeFavouritePost(post)
            })
            .disposed(by: disposeBag)
    }
}
