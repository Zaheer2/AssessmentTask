//
//  Coordinator.swift
//  AssessmentTask
//
//  Created by M. Zaheer  on 4/29/26.
//

import UIKit

// Coordinator pattern protocol
protocol Coordinator: AnyObject {
    // Stores child coordinators to prevent deallocation
    var childCoordinators: [Coordinator] { get set }
    
    // Starts the coordinator navigation flow
    func start()
}
