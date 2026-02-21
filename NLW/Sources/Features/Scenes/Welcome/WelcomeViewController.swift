//
//  WelcomeViewController.swift
//  NLW
//
//  Created by Matheus on 19/02/2026.
//

//
//  SplashViewController.swift
//  NLW
//
//  Created by Matheus on 19/02/2026.
//
import Foundation
import UIKit

class WelcomeViewController:UIViewController{
    let contentView:WelcomeView
    init(contentView:WelcomeView){
        self.contentView=contentView
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder:NSCoder){
        fatalError("init (coder:) has not been implemented")
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
    }
    private func setup(){
        self.view.addSubview(contentView)
        setupConstraints()
        
    }
    private func setupConstraints(){
        self.setupContentViewToViewController(contentView: contentView)
    }
}
