//
//  GroupCell.swift
//  PhotoScanApp
//
//  Created by buse 2 on 27.08.2025.
//

import UIKit

class GroupCell: UICollectionViewCell {
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 18, weight: .semibold)
        label.textAlignment = .center
        label.textColor = .label
        return label
    }()
    
    private let countLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14, weight: .regular)
        label.textAlignment = .center
        label.textColor = .secondaryLabel
        return label
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        contentView.backgroundColor = UIColor(red: 255/255, green: 255/255, blue: 255/255, alpha: 0.25)
        contentView.layer.cornerRadius = 28
        contentView.layer.shadowColor = UIColor.black.cgColor
        contentView.layer.shadowOffset = CGSize(width: 0, height: 12)
        contentView.layer.shadowRadius = 24
        contentView.layer.shadowOpacity = 0.08
        
        contentView.layer.borderWidth = 1.5
        contentView.layer.borderColor = UIColor.white.withAlphaComponent(0.4).cgColor
        
        let gradientLayer = CAGradientLayer()
        gradientLayer.colors = [
            UIColor.white.withAlphaComponent(0.15).cgColor,
            UIColor.clear.cgColor,
            UIColor.black.withAlphaComponent(0.02).cgColor
        ]
        gradientLayer.startPoint = CGPoint(x: 0, y: 0)
        gradientLayer.endPoint = CGPoint(x: 1, y: 1)
        contentView.layer.addSublayer(gradientLayer)
        
        contentView.addSubview(titleLabel)
        contentView.addSubview(countLabel)
        
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        countLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            titleLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            titleLabel.centerYAnchor.constraint(equalTo: contentView.centerYAnchor, constant: -10),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            
            countLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            countLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            countLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            countLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8)
        ])
    }
    
    func configure(with groupResult: GroupResult) {
        if let group = groupResult.group {
            titleLabel.text = "Group \(group.rawValue.uppercased())"
            let colors = [
                UIColor(red: 59/255, green: 130/255, blue: 246/255, alpha: 1),
                UIColor(red: 99/255, green: 102/255, blue: 241/255, alpha: 1),
                UIColor(red: 139/255, green: 92/255, blue: 246/255, alpha: 1),
                UIColor(red: 168/255, green: 85/255, blue: 247/255, alpha: 1),
                UIColor(red: 236/255, green: 72/255, blue: 153/255, alpha: 1),
                UIColor(red: 239/255, green: 68/255, blue: 68/255, alpha: 1)
            ]
            let colorIndex = PhotoGroup.allCases.firstIndex(of: group) ?? 0
            contentView.backgroundColor = colors[colorIndex % colors.count].withAlphaComponent(0.1)
            titleLabel.textColor = colors[colorIndex % colors.count]
        } else {
            titleLabel.text = "Others"
            contentView.backgroundColor = UIColor(red: 100/255, green: 116/255, blue: 139/255, alpha: 0.1)
            titleLabel.textColor = UIColor(red: 100/255, green: 116/255, blue: 139/255, alpha: 1)
        }
        countLabel.text = "\(groupResult.count) photos"
    }
}
