//
//  PostsAPIRouter.swift
//  AssessmentTask
//
//  Created by M. Zaheer  on 4/30/26.
//

import Foundation
import Alamofire

enum PostsAPIRouter: URLRequestConvertible {
    // Build the request used to fetch posts.
    func asURLRequest() throws -> URLRequest {
        let urlString = APIConstants.baseURL+APIConstants.APIEndpoint.postURL
        var urlRequest = URLRequest(url: try urlString.asURL()) // convert string to url directly
        urlRequest.method = method
        return urlRequest
    }
    
    case posts
    
    // Return endpoint path for each route.
    private var path: String {
        switch self {
        case .posts:
            return "\(APIConstants.APIEndpoint.postURL)"
        }
    }
    
    // Return HTTP method for each route.
    private var method: HTTPMethod {
        switch self {
        case .posts:
            return .get
        }
    }
}
