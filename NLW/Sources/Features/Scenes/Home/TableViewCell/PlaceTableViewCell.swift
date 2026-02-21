//
//  PlaceTableViewCell.swift
//  NLW
//
//  Created by Matheus on 20/02/2026.
//

import UIKit

class PlaceTableViewCell:UITableViewCell {
    static let identifier = "PlaceTableViewCell"
    let itemImageView:UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 8
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    let titleLabel:UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = Typography.titleSM
        return label
    }()
    let descriptionLabel:UILabel = {
        let label = UILabel()
        label.font=Typography.textXS
        label.translatesAutoresizingMaskIntoConstraints = false
        label.numberOfLines = 0
        label.textColor = Colors.gray500
        label.font = Typography.textSM
        return label
    }()
    let ticketIcon:UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFit
        imageView.image = UIImage(named:"ticket")
        imageView.tintColor = Colors.redBase
        return imageView
    }()
    let ticketLabel:UILabel = {
        let label = UILabel()
        label.font=Typography.textXS
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textColor = Colors.gray400
        return label
    }()
    let containerView:UIView = {
        let view = UIView()
        view.layer.cornerRadius = 8
        view.layer.borderWidth = 1
        view.layer.borderColor = Colors.gray200.cgColor
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    override init(style:UITableViewCell.CellStyle,reuseIdentifier:String?){
        super.init(style:style,reuseIdentifier:reuseIdentifier)
        setupUI()
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    private func setupUI(){
        containerView.addSubview(containerView)
        containerView.addSubview(itemImageView)
        containerView.addSubview(titleLabel)
        containerView.addSubview(descriptionLabel)
        containerView.addSubview(ticketIcon)
        containerView.addSubview(ticketLabel)
        setupConstraints()
    }
    private func setupConstraints(){
        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo:contentView.topAnchor, constant:8),
            containerView.leadingAnchor.constraint(equalTo:contentView.leadingAnchor, constant:8),
            containerView.trailingAnchor.constraint(equalTo:contentView.trailingAnchor, constant:8),
            containerView.bottomAnchor.constraint(equalTo:contentView.bottomAnchor , constant:8),
            
            itemImageView.topAnchor.constraint(equalTo: containerView.topAnchor, constant:8),
            itemImageView.bottomAnchor.constraint(equalTo: containerView.bottomAnchor, constant:-8),
            itemImageView.leadingAnchor.constraint(equalTo:containerView.leadingAnchor, constant: 8),
            itemImageView.centerYAnchor.constraint(equalTo:containerView.centerYAnchor),
            itemImageView.widthAnchor.constraint(equalToConstant: 116),
            itemImageView.heightAnchor.constraint(equalToConstant: 124),
            
            titleLabel.topAnchor.constraint(equalTo:containerView.topAnchor,constant:8 ),
            titleLabel.leadingAnchor.constraint(equalTo:itemImageView.trailingAnchor,constant:16),
            titleLabel.trailingAnchor.constraint(equalTo:containerView.trailingAnchor,constant: -8),
            
            descriptionLabel.topAnchor.constraint(equalTo: titleLabel.topAnchor,constant:4),
            descriptionLabel.leadingAnchor.constraint(equalTo: itemImageView.trailingAnchor,constant:16),
            descriptionLabel.leadingAnchor.constraint(equalTo: containerView.trailingAnchor,constant:-8),
            
            ticketIcon.leadingAnchor.constraint(equalTo: itemImageView.trailingAnchor, constant: 16),
            ticketIcon.bottomAnchor.constraint(equalTo: containerView.bottomAnchor, constant: -8),
            ticketIcon.widthAnchor.constraint(equalToConstant: 13),
            ticketIcon.heightAnchor.constraint(equalToConstant: 11),
            
            ticketLabel.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 8),
            ticketLabel.centerYAnchor.constraint(equalTo: ticketLabel.centerYAnchor),
            ticketLabel.leadingAnchor.constraint(equalTo: ticketLabel.trailingAnchor,constant: 4),
        ])
    }
    func configure(with place:Place){
        if let url = URL(string:place.cover){
            URLSession.shared.dataTask(with: url){
                data,_,_ in if let data = data, let image = UIImage(data:data){
                    DispatchQueue.main.async {
                        self.itemImageView.image = image
                    }
                }
            }
        }
        titleLabel.text = place.title
        descriptionLabel.text = place.description
        ticketLabel.text = "\(place.coupons)cupons disponiveis"
    }
}
