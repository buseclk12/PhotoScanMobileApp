//
//  PhotoGroupsView.swift
//  PhotoScanApp
//
//  Created by buse 2 on 27.08.2025.
//

import UIKit

protocol PhotoGroupsViewDelegate: AnyObject {
    func searchTextChanged(_ searchText: String)
}

class PhotoGroupsView: UIView {
    
    weak var delegate: PhotoGroupsViewDelegate?
    
    private let backgroundGradientLayer = CAGradientLayer()
    
    private lazy var groupsTitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Photo Groups"
        label.font = .systemFont(ofSize: 36, weight: .heavy)
        label.textColor = UIColor(red: 30/255, green: 41/255, blue: 59/255, alpha: 1)
        label.textAlignment = .center
        label.alpha = 0
        return label
    }()

    private lazy var groupsSubtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Smartly organized by similarity"
        label.font = .systemFont(ofSize: 18, weight: .medium)
        label.textColor = UIColor(red: 100/255, green: 116/255, blue: 139/255, alpha: 1)
        label.textAlignment = .center
        label.alpha = 0
        return label
    }()

    private lazy var searchBar: UISearchBar = {
        let searchBar = UISearchBar()
        searchBar.placeholder = "Search groups..."
        searchBar.searchBarStyle = .minimal
        searchBar.backgroundColor = .clear
        searchBar.tintColor = UIColor(red: 59/255, green: 130/255, blue: 246/255, alpha: 1)
        searchBar.delegate = self
        
        let textField = searchBar.searchTextField
        textField.backgroundColor = UIColor(red: 241/255, green: 245/255, blue: 249/255, alpha: 1)
        textField.layer.cornerRadius = 12
        textField.layer.masksToBounds = true
        textField.font = .systemFont(ofSize: 16, weight: .medium)
        textField.textColor = UIColor(red: 30/255, green: 41/255, blue: 59/255, alpha: 1)
        
        searchBar.alpha = 0
        return searchBar
    }()

    private lazy var pageControl: UIPageControl = {
        let pc = UIPageControl()
        pc.currentPageIndicatorTintColor = UIColor(red: 59/255, green: 130/255, blue: 246/255, alpha: 1)
        pc.pageIndicatorTintColor = UIColor(red: 100/255, green: 116/255, blue: 139/255, alpha: 0.4)
        pc.hidesForSinglePage = true
        pc.isUserInteractionEnabled = false
        pc.isHidden = true
        return pc
    }()
    
    private lazy var groupsCollectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumInteritemSpacing = 16
        layout.minimumLineSpacing = 24
        layout.sectionInset = UIEdgeInsets(top: 24, left: 40, bottom: 8, right: 40)
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.backgroundColor = .clear
        collectionView.register(GroupCell.self, forCellWithReuseIdentifier: "GroupCell")
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.isPagingEnabled = true
        return collectionView
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        backgroundGradientLayer.frame = bounds
    }
    
    private func setupUI() {
        backgroundGradientLayer.colors = [
            UIColor(red: 248/255, green: 250/255, blue: 252/255, alpha: 1).cgColor,
            UIColor(red: 241/255, green: 245/255, blue: 249/255, alpha: 1).cgColor,
            UIColor(red: 226/255, green: 232/255, blue: 240/255, alpha: 1).cgColor
        ]
        backgroundGradientLayer.startPoint = CGPoint(x: 0, y: 0)
        backgroundGradientLayer.endPoint = CGPoint(x: 1, y: 1)
        layer.insertSublayer(backgroundGradientLayer, at: 0)
        
        addSubview(groupsTitleLabel)
        addSubview(groupsSubtitleLabel)
        addSubview(searchBar)
        addSubview(groupsCollectionView)
        addSubview(pageControl)
        
        groupsTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        groupsSubtitleLabel.translatesAutoresizingMaskIntoConstraints = false
        searchBar.translatesAutoresizingMaskIntoConstraints = false
        groupsCollectionView.translatesAutoresizingMaskIntoConstraints = false
        pageControl.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            groupsTitleLabel.topAnchor.constraint(equalTo: topAnchor, constant: 65),
            groupsTitleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            groupsTitleLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            
            groupsSubtitleLabel.topAnchor.constraint(equalTo: groupsTitleLabel.bottomAnchor, constant: 8),
            groupsSubtitleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            groupsSubtitleLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            
            searchBar.topAnchor.constraint(equalTo: groupsSubtitleLabel.bottomAnchor, constant: 16),
            searchBar.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            searchBar.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            searchBar.heightAnchor.constraint(equalToConstant: 44),
            
            groupsCollectionView.centerYAnchor.constraint(equalTo: centerYAnchor, constant: 10),
            groupsCollectionView.leadingAnchor.constraint(equalTo: leadingAnchor),
            groupsCollectionView.trailingAnchor.constraint(equalTo: trailingAnchor),
            groupsCollectionView.heightAnchor.constraint(equalToConstant: 320),
            
            pageControl.topAnchor.constraint(equalTo: groupsCollectionView.bottomAnchor, constant: -45),
            pageControl.centerXAnchor.constraint(equalTo: centerXAnchor),
            pageControl.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -20)
        ])
    }
    
    func configure(delegate: UICollectionViewDelegate, dataSource: UICollectionViewDataSource, searchDelegate: PhotoGroupsViewDelegate) {
        groupsCollectionView.delegate = delegate
        groupsCollectionView.dataSource = dataSource
        self.delegate = searchDelegate
    }
    
    func updatePageControl(count: Int, isHidden: Bool) {
        pageControl.numberOfPages = count
        pageControl.currentPage = 0
        pageControl.isHidden = isHidden
    }
    
    func showSearchBar() {
        UIView.animate(withDuration: 0.3) {
            self.searchBar.alpha = 1
        }
    }
    
    func hideSearchBar() {
        UIView.animate(withDuration: 0.3) {
            self.searchBar.alpha = 0
        }
    }
    
    func animateInitialLoad() {
        UIView.animate(withDuration: 0.8, delay: 0.2, usingSpringWithDamping: 0.8, initialSpringVelocity: 0.5, options: [], animations: {
            self.groupsTitleLabel.alpha = 1
            self.groupsTitleLabel.transform = CGAffineTransform(translationX: 0, y: 0)
        })
        
        UIView.animate(withDuration: 0.8, delay: 0.4, usingSpringWithDamping: 0.8, initialSpringVelocity: 0.5, options: [], animations: {
            self.groupsSubtitleLabel.alpha = 1
            self.groupsSubtitleLabel.transform = CGAffineTransform(translationX: 0, y: 0)
        })
    }
    
    func reloadData() {
        groupsCollectionView.reloadData()
    }
}

// MARK: - UISearchBarDelegate
extension PhotoGroupsView: UISearchBarDelegate {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        delegate?.searchTextChanged(searchText)
    }
    
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        searchBar.resignFirstResponder()
    }
    
    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        searchBar.text = ""
        searchBar.resignFirstResponder()
        delegate?.searchTextChanged("")
    }
}
