//
//  ActionButtonsView.swift
//  PhotoScanApp
//
//  Created by buse 2 on 27.08.2025.
//

import UIKit

protocol ActionButtonsViewDelegate: AnyObject {
    func scanButtonTapped()
    func resetButtonTapped()
}

class ActionButtonsView: UIView {
    
    weak var delegate: ActionButtonsViewDelegate?
    
    private lazy var scanButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Start Scan", for: .normal)
        
        let gradientLayer = CAGradientLayer()
        gradientLayer.colors = [
            UIColor(red: 59/255, green: 130/255, blue: 246/255, alpha: 1).cgColor,
            UIColor(red: 99/255, green: 102/255, blue: 241/255, alpha: 1).cgColor
        ]
        gradientLayer.startPoint = CGPoint(x: 0, y: 0)
        gradientLayer.endPoint = CGPoint(x: 1, y: 1)
        button.layer.insertSublayer(gradientLayer, at: 0)
        
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 16
        button.titleLabel?.font = .systemFont(ofSize: 17, weight: .semibold)
        button.layer.shadowColor = UIColor(red: 59/255, green: 130/255, blue: 246/255, alpha: 1).cgColor
        button.layer.shadowOpacity = 0.3
        button.layer.shadowOffset = CGSize(width: 0, height: 6)
        button.layer.shadowRadius = 12
        button.addTarget(self, action: #selector(scanButtonTapped), for: .touchUpInside)
        
        let config = UIImage.SymbolConfiguration(pointSize: 18, weight: .medium)
        let icon = UIImage(systemName: "camera.viewfinder", withConfiguration: config)
        button.setImage(icon, for: .normal)
        button.tintColor = .white
        button.imageEdgeInsets = UIEdgeInsets(top: 0, left: -8, bottom: 0, right: 0)
        button.titleEdgeInsets = UIEdgeInsets(top: 0, left: 8, bottom: 0, right: 0)
        
        return button
    }()
    
    private lazy var resetButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Reset", for: .normal)
        button.backgroundColor = UIColor(red: 248/255, green: 250/255, blue: 252/255, alpha: 0.9)
        button.setTitleColor(UIColor(red: 59/255, green: 130/255, blue: 246/255, alpha: 1), for: .normal)
        button.layer.cornerRadius = 16
        button.layer.borderWidth = 1.5
        button.layer.borderColor = UIColor(red: 59/255, green: 130/255, blue: 246/255, alpha: 0.3).cgColor
        button.titleLabel?.font = .systemFont(ofSize: 17, weight: .semibold)
        button.layer.shadowColor = UIColor.black.cgColor
        button.layer.shadowOpacity = 0.1
        button.layer.shadowOffset = CGSize(width: 0, height: 2)
        button.layer.shadowRadius = 4
        button.isHidden = true
        button.addTarget(self, action: #selector(resetButtonTapped), for: .touchUpInside)
        
        let config = UIImage.SymbolConfiguration(pointSize: 16, weight: .medium)
        let icon = UIImage(systemName: "arrow.clockwise", withConfiguration: config)
        button.setImage(icon, for: .normal)
        button.tintColor = UIColor(red: 59/255, green: 130/255, blue: 246/255, alpha: 1)
        button.imageEdgeInsets = UIEdgeInsets(top: 0, left: -6, bottom: 0, right: 0)
        button.titleEdgeInsets = UIEdgeInsets(top: 0, left: 6, bottom: 0, right: 0)
        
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
        addSubview(scanButton)
        addSubview(resetButton)
        
        scanButton.translatesAutoresizingMaskIntoConstraints = false
        resetButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            scanButton.centerYAnchor.constraint(equalTo: centerYAnchor),
            scanButton.centerXAnchor.constraint(equalTo: centerXAnchor, constant: -100),
            scanButton.heightAnchor.constraint(equalToConstant: 52),
            scanButton.widthAnchor.constraint(equalToConstant: 140),
            
            resetButton.centerYAnchor.constraint(equalTo: centerYAnchor),
            resetButton.centerXAnchor.constraint(equalTo: centerXAnchor, constant: 100),
            resetButton.heightAnchor.constraint(equalToConstant: 52),
            resetButton.widthAnchor.constraint(equalToConstant: 140)
        ])
    }
    
    @objc private func scanButtonTapped() {
        UIView.animate(withDuration: 0.1, animations: {
            self.scanButton.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
        }) { _ in
            UIView.animate(withDuration: 0.1) {
                self.scanButton.transform = .identity
            }
        }
        
        delegate?.scanButtonTapped()
    }
    
    @objc private func resetButtonTapped() {
        UIView.animate(withDuration: 0.1, animations: {
            self.resetButton.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
        }) { _ in
            UIView.animate(withDuration: 0.1) {
                self.resetButton.transform = .identity
            }
        }
        
        delegate?.resetButtonTapped()
    }
    
    func updateScanButton(_ isScanning: Bool) {
        scanButton.isHidden = isScanning
        scanButton.isEnabled = !isScanning
        scanButton.backgroundColor = isScanning ? .systemGray : UIColor(red: 59/255, green: 130/255, blue: 246/255, alpha: 1)
        
        resetButton.isHidden = false
    }
    
    func showStartButton() {
        scanButton.isHidden = false
        resetButton.isHidden = true
    }
}
