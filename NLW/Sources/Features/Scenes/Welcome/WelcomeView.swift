//
//  View.swift
//  NLW
//
//  Created by Matheus on 19/02/2026.
//

import UIKit

final class WelcomeView: UIView {
    private let logoImageView: UIImageView = {
        let image = UIImageView(image: UIImage(named: "logo"))
        image.translatesAutoresizingMaskIntoConstraints = false
        image.contentMode = .scaleAspectFit
        return image
    }()
    private let welcomeLabel: UILabel = {
        let label = UILabel()
        label.text = "Bem-vindo ao Nearby"
        label.font=Typography.titleXL
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.text = "Tenha cupons de vantagem para usar nos seus estabelecimentos favoritos"
        label.font=Typography.textMD
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    private let subTextForTips:UILabel = {
        let label = UILabel()
        label.text="Veja como funciona"
        label.font=Typography.textMD
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    private let tipsStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.spacing = 24
        stackView.axis = .vertical
        stackView.translatesAutoresizingMaskIntoConstraints = false
        return stackView
    }()
    
    private let startButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Comecar", for: .normal)
        button.backgroundColor = Colors.greenBase
        button.setTitleColor(Colors.gray100, for: .normal)
        button.layer.cornerRadius = 8
        button.titleLabel?.font = Typography.action
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    private func setupUI() {
        backgroundColor = .systemBackground
        setupTips()
        self.addSubview(logoImageView)
        self.addSubview(welcomeLabel)
        self.addSubview(descriptionLabel)
        self.addSubview(tipsStackView)
        self.addSubview(startButton)
        self.addSubview(subTextForTips)
        setupConstraints()
    }
    
    private func setupTips() {
        guard let icon1 = UIImage(named: "mapIcon") else {return}
        guard let icon2 = UIImage(named: "qrcode") else {return}
        guard let icon3 = UIImage(named: "ticket") else {return}
        
         let tip1 = TipsView(icon:icon1,
                                  title: "Encontre estabelecimentos",
                                  description: "Veja locais perto de voce parceiros da Nearby")
        
        let tip2 = TipsView(icon:icon2,
                                  title: "Ative o cupom com o QR Code",
                                  description: "Escaneie o codigo no local para obter desconto")
        
        let tip3 = TipsView(icon: icon3,
                                  title: "Garanta vantagens perto de voce",
                                  description: "Ative cupons de onde estiver, em diferentes tipos de estabelecimento")

        tipsStackView.addArrangedSubview(tip1)
        tipsStackView.addArrangedSubview(tip2)
        tipsStackView.addArrangedSubview(tip3)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            logoImageView.topAnchor.constraint(equalTo: self.topAnchor, constant: 16),
            logoImageView.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 40),
            logoImageView.widthAnchor.constraint(equalToConstant: 48),
            logoImageView.heightAnchor.constraint(equalToConstant: 48),

            welcomeLabel.topAnchor.constraint(equalTo: logoImageView.bottomAnchor, constant: 28),
            welcomeLabel.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 40),

            descriptionLabel.topAnchor.constraint(equalTo: welcomeLabel.bottomAnchor, constant: 16),
            descriptionLabel.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant:24),
            descriptionLabel.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -24),
            
            subTextForTips.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 16),
            subTextForTips.leadingAnchor.constraint(equalTo:leadingAnchor, constant: 24),

            tipsStackView.topAnchor.constraint(equalTo: subTextForTips.bottomAnchor, constant: 24),
            tipsStackView.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 24),
            tipsStackView.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -24),

            startButton.bottomAnchor.constraint(equalTo: self.bottomAnchor, constant: -24),
            startButton.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: 40),
            startButton.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -40),
            startButton.heightAnchor.constraint(equalToConstant: 56)
        ])
    }
}
