//
//  HomeViewController.swift
//  AssessmentTask
//
//  Created by M. Zaheer  on 4/29/26.
//

import UIKit

class HomeTabBarController: UITabBarController {
    private let sessionManager: SessionManagerProtocol

    //MARK: - Required init()
    // Build this controller when loaded from storyboard
    required init?(coder: NSCoder) {
        self.sessionManager = SessionManager()
        super.init(coder: coder)
    }
    
    //MARK: - viewDidLoad
    override func viewDidLoad() {
        super.viewDidLoad()
        configureTabBarItems()
    }
    
    //MARK: - configureTabBarItems
    private func configureTabBarItems() {
        guard let tabs = viewControllers else { return }

        let config: [(title: String, icon: String, selectedIcon: String)] = [
            ("Posts", "doc.plaintext", "doc.plaintext.fill"),
            ("Favorites", "heart", "heart.fill")
        ]

        for (index, controller) in tabs.enumerated() where index < config.count {
            let tab = config[index]
            guard let item = controller.tabBarItem else { continue }
            
            item.title = tab.title
            item.image = UIImage(systemName: tab.icon)
            item.selectedImage = UIImage(systemName: tab.selectedIcon)

            if let nav = controller as? UINavigationController {
                nav.topViewController?.title = tab.title
            }
        }

        tabBar.tintColor = .systemBlue
        tabBar.unselectedItemTintColor = .systemGray
    }
}
