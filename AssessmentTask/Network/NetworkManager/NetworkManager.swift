//
//  NetworkManager.swift
//  AssessmentTask
//
//  Created by M. Zaheer  on 4/30/26.
//

import Foundation
import Alamofire
import RxSwift

protocol NetworkManagerProtocol {
    func request<T: Decodable>(route: URLRequestConvertible) -> Observable<T>
}

final class NetworkManager: NetworkManagerProtocol {
    // Network request, decoding into the expected model
    func request<T: Decodable>(route: URLRequestConvertible) -> Observable<T> {
        Observable.create { observer in
            let request = AF.request(route)
                .validate()
                .responseDecodable(of: T.self) { response in
                    switch response.result {
                    case .success(let data):
                        observer.onNext(data)
                        observer.onCompleted()
                    case .failure(let error):
                        observer.onError(error)
                    }
                }
            
            return Disposables.create {
                request.cancel()
            }
        }
    }
    
    
}
