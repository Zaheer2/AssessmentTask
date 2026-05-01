//
//  Untitled.swift
//  AssessmentTask
//
//  Created by M. Zaheer  on 4/29/26.
//

import UIKit

final class AppCoordinator  {
    
    // Properties
    private var sessionManager: SessionManagerProtocol
    var childCoordinators: [Coordinator] = [] // tracks child coordinators
    private var navigationController: UINavigationController
    private var repository: PostRepository
    
    // MARK: - Initializer
    init(sessionManager: SessionManagerProtocol, navigationController: UINavigationController, repository: PostRepository) {
        self.sessionManager = sessionManager
        self.navigationController = navigationController
        self.repository = repository
    }
    
    // MARK: - Navigation
    // screen 1: Login as root
    func navigateToLogin() {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        guard let vc = storyboard.instantiateViewController(withIdentifier: "LoginViewController") as? LoginViewController else {
            return
        }

        let loginVM = LoginViewModel(sessionManager: sessionManager)
        vc.viewModel = loginVM
        vc.onLoginSuccessfully = { [weak self] in
            self?.navigateToHome()
        }
        navigationController.setViewControllers([vc], animated: false)
    }

    // screen 2: Home tab screen as root
    func navigateToHome() {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        guard let homeVC = storyboard.instantiateViewController(withIdentifier: "HomeTabBarController") as? HomeTabBarController else {
            return
        }
        navigationController.setViewControllers([homeVC], animated: false)
    }
}

// MARK: - Coordinator Protocol
extension AppCoordinator: Coordinator {
    // Entry point based on login state
    func start() {
        sessionManager.isLoggedIn() ? navigateToHome() : navigateToLogin()
    }
}
