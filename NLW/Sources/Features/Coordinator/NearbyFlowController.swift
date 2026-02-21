//
//  NearbyFlowController.swift
//  NLW
//
//  Created by Matheus on 19/02/2026.
//
import Foundation
import UIKit

class NearbyFlowController{
    private var navigationController:UINavigationController?
    public init(){
    }
    func start()->UINavigationController?{
        let contentView = SplashView()
        let startViewController = HomeViewController()
        self.navigationController = UINavigationController(rootViewController: startViewController)
        return navigationController
    }
}
extension NearbyFlowController:SplashFlowDelegate{
        func decideNavigationFlow(){
        let contentView = WelcomeView()
        let welcomeViewController = WelcomeViewController(contentView:contentView)
        navigationController?.pushViewController(welcomeViewController, animated: true)
    }
}

