//
//  ProgressView.swift
//  PhotoScanApp
//
//  Created by buse 2 on 27.08.2025.
//

import UIKit

class ProgressView: UIView {
    
    private lazy var progressView: UIProgressView = {
        let progressView = UIProgressView(progressViewStyle: .default)
        progressView.isHidden = true
        progressView.progress = 0.0
        progressView.layer.cornerRadius = 12
        progressView.clipsToBounds = true
        progressView.progressTintColor = UIColor(red: 59/255, green: 130/255, blue: 246/255, alpha: 1)
        progressView.trackTintColor = UIColor(red: 226/255, green: 232/255, blue: 240/255, alpha: 0.8)
        progressView.backgroundColor = UIColor(red: 248/255, green: 250/255, blue: 252/255, alpha: 0.9)
        progressView.layer.shadowColor = UIColor(red: 59/255, green: 130/255, blue: 246/255, alpha: 1).cgColor
        progressView.layer.shadowOffset = CGSize(width: 0, height: 4)
        progressView.layer.shadowRadius = 8
        progressView.layer.shadowOpacity = 0.2
        progressView.layer.borderWidth = 1.5
        progressView.layer.borderColor = UIColor(red: 59/255, green: 130/255, blue: 246/255, alpha: 0.2).cgColor
        return progressView
    }()
    
    private lazy var progressLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 15, weight: .semibold)
        label.textColor = UIColor(red: 59/255, green: 130/255, blue: 246/255, alpha: 1)
        label.isHidden = true
        return label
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
        addSubview(progressLabel)
        addSubview(progressView)
        
        progressLabel.translatesAutoresizingMaskIntoConstraints = false
        progressView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            progressLabel.bottomAnchor.constraint(equalTo: progressView.topAnchor, constant: -8),
            progressLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 24),
            progressLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -24),
            
            progressView.topAnchor.constraint(equalTo: topAnchor),
            progressView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 24),
            progressView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -24),
            progressView.heightAnchor.constraint(equalToConstant: 14),
            progressView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }
    
    func updateProgress(_ progress: ScanProgress?) {
        if let progress = progress {
            if progress.percentage >= 1.0 {
                progressView.isHidden = true
                progressLabel.isHidden = true
            } else {
                progressView.isHidden = false
                progressLabel.isHidden = false
                
                UIView.animate(withDuration: 0.3, delay: 0, options: [.curveEaseInOut], animations: {
                    self.progressView.progress = Float(progress.percentage)
                })
                
                progressLabel.text = "Scanning photos \(Int(progress.percentage * 100))%  •  \(progress.processedAssets)/\(progress.totalAssets)"
            }
        } else {
            progressView.isHidden = true
            progressLabel.isHidden = true
        }
    }
}
