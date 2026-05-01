//
//  LoginViewModel.swift
//  AssessmentTask
//
//  Created by M. Zaheer  on 4/29/26.
//

import Foundation
import RxSwift
import RxCocoa

final class LoginViewModel {
    // MARK: - Inputs
    // Email TF value
    let emailInput = BehaviorRelay<String>(value: "")
    
    // Password TF value
    let passwordInput = BehaviorRelay<String>(value: "")
    
    // login button triggerer
    let submitButtomTapped = PublishRelay<Void>()
    
    // MARK: - Outputs
    // Enables/disables login button based on validation
    let isSubmitButtonEnabled: Observable<Bool>
    
    // Emits when login succeeds
    let loginSucceeded: Observable<Void>
    
    let sessionManager: SessionManagerProtocol
    
    // Build output streams for button state and login action.
    init(sessionManager: SessionManagerProtocol) {
        self.sessionManager = sessionManager
        
        isSubmitButtonEnabled = Observable.combineLatest(emailInput,passwordInput)
            .map { $0.isValidEmail && $1.isValidPassword }
            .distinctUntilChanged()
        
        loginSucceeded = submitButtomTapped
            .withLatestFrom(Observable.combineLatest(emailInput.asObservable(), passwordInput.asObservable()))
            .do(onNext: { [sessionManager] email, password in
                sessionManager.saveSession(email: email, pwd: password)
            })
            .map { _ in () }
            
    }
    
}
