//
//  UIViewController+ext.swift
//  NLW
//
//  Created by Matheus on 19/02/2026.
//
import UIKit

extension UIViewController{
    public func setupContentViewToViewController(contentView: UIView) {
            contentView.translatesAutoresizingMaskIntoConstraints = false
            
            NSLayoutConstraint.activate([
                contentView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
                contentView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
                contentView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
                contentView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
            ])
        }
}
