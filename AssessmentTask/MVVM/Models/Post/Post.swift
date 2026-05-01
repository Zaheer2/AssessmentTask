//
//  Post.swift
//  AssessmentTask
//
//  Created by M. Zaheer  on 4/29/26.
//

import Foundation

struct Post: Codable, Equatable {
    let userId: Int
    let id: Int
    let title: String
    let body: String
    var isFavorite: Bool = false

    enum CodingKeys: String, CodingKey {
        case userId
        case id
        case title
        case body
    }
}

