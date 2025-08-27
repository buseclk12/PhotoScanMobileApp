//
//  OnboardingViewController.swift
//  PhotoScanApp
//
//  Created by buse 2 on 27.08.2025.
//

import UIKit

class OnboardingViewController: UIViewController {
    var onFinished: (() -> Void)?
    private let titleLabel = UILabel()
    private let subtitleLabel = UILabel()
    private let continueButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        titleLabel.text = "PhotoScan"
        titleLabel.font = .systemFont(ofSize: 42, weight: .heavy)
        titleLabel.textAlignment = .center
        titleLabel.textColor = UIColor(red: 59/255, green: 130/255, blue: 246/255, alpha: 1)

        subtitleLabel.text = "AI-powered photo organization"
        subtitleLabel.font = .systemFont(ofSize: 20, weight: .medium)
        subtitleLabel.textAlignment = .center
        subtitleLabel.textColor = UIColor(red: 100/255, green: 116/255, blue: 139/255, alpha: 1)
        subtitleLabel.numberOfLines = 0

        continueButton.setTitle("Get Started", for: .normal)
        
        let gradientLayer = CAGradientLayer()
        gradientLayer.colors = [
            UIColor(red: 59/255, green: 130/255, blue: 246/255, alpha: 1).cgColor,
            UIColor(red: 99/255, green: 102/255, blue: 241/255, alpha: 1).cgColor
        ]
        gradientLayer.startPoint = CGPoint(x: 0, y: 0)
        gradientLayer.endPoint = CGPoint(x: 1, y: 1)
        continueButton.layer.insertSublayer(gradientLayer, at: 0)
        
        continueButton.setTitleColor(.white, for: .normal)
        continueButton.layer.cornerRadius = 18
        continueButton.titleLabel?.font = .systemFont(ofSize: 18, weight: .semibold)
        continueButton.layer.shadowColor = UIColor(red: 59/255, green: 130/255, blue: 246/255, alpha: 1).cgColor
        continueButton.layer.shadowOpacity = 0.3
        continueButton.layer.shadowOffset = CGSize(width: 0, height: 6)
        continueButton.layer.shadowRadius = 12
        continueButton.addTarget(self, action: #selector(finish), for: .touchUpInside)

        let stack = UIStackView(arrangedSubviews: [titleLabel, subtitleLabel, continueButton])
        stack.axis = .vertical
        stack.spacing = 20
        stack.alignment = .fill
        view.addSubview(stack)
        stack.translatesAutoresizingMaskIntoConstraints = false
        continueButton.heightAnchor.constraint(equalToConstant: 52).isActive = true

        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }

    @objc private func finish() {
        onFinished?()
    }
}
