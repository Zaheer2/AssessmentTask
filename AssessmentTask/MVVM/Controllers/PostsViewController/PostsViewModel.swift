//
//  PostsViewModel.swift
//  AssessmentTask
//
//  Created by M. Zaheer  on 4/29/26.
//

import Foundation
import RxSwift
import RxCocoa

final class PostsViewModel {
    let populateData = PublishRelay<Void>()
    let favoriteSelected = PublishRelay<Post>()
    
    let responsePosts : Observable<[Post]>
    let error: Observable<String>
    private let disposeBag = DisposeBag()
    
    // Wiring post loading and favorite toggle actions
    init(repository: PostFetachableProtocol) {
        let errorRelay = PublishRelay<String>()
        self.error = errorRelay.asObservable()
        
        self.responsePosts = populateData
            .flatMapLatest {
                repository.getPostsFromAPI()
                    .catch { error in
                        errorRelay.accept(error.localizedDescription)
                        return .just([])
                    }
            }
            .share(replay: 1, scope: .whileConnected)
        
        favoriteSelected
            .subscribe(onNext: { post in
                repository.toggleFavoritePosts(post)
            })
            .disposed(by: disposeBag)
    }
}
