//
//  PostObject.swift
//  AssessmentTask
//
//  Created by M. Zaheer  on 5/1/26.
//

import Foundation
import RealmSwift

final class PostObject: Object {
    @Persisted(primaryKey: true) var id: Int
    @Persisted var userId: Int
    @Persisted var title: String = ""
    @Persisted var body: String = ""
    @Persisted var isFavorite: Bool = false
}

extension PostObject {
    convenience init(post: Post) {
        self.init()
        self.id = post.id
        self.title = post.title
        self.body = post.body
        self.userId = post.userId
        self.isFavorite = post.isFavorite
    }
}

extension PostObject {
    // computed property creating new post with current PostObject fields
    var model: Post {
        Post(userId: userId, id: id, title: title, body: body, isFavorite: isFavorite)
    }
}
