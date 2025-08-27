//
//  ViewController.swift
//  PhotoScanApp
//
//  Created by buse çelik on 25.08.2025.
//

import UIKit
import SwiftUI
import Combine

class ViewController: UIViewController {
    
    private var viewModel = PhotoScanViewModel()
    private var cancellables = Set<AnyCancellable>()
    
    private lazy var photoGroupsView = PhotoGroupsView()
    private lazy var progressView = ProgressView()
    private lazy var actionButtonsView = ActionButtonsView()
    
    private lazy var permissionLabel: UILabel = {
        let label = UILabel()
        label.text = "Photo library access is required to scan photos"
        label.textAlignment = .center
        label.numberOfLines = 0
        label.textColor = UIColor(red: 100/255, green: 116/255, blue: 139/255, alpha: 1)
        label.isHidden = true
        return label
    }()
    
    private lazy var emptyStateView: UIView = {
        let container = UIView()
        container.backgroundColor = .clear

        let stack = UIStackView()
        stack.axis = .vertical
        stack.alignment = .center
        stack.spacing = 12

        let icon = UIImageView(image: UIImage(systemName: "photo.on.rectangle.angled"))
        icon.tintColor = UIColor(red: 59/255, green: 130/255, blue: 246/255, alpha: 1)
        icon.contentMode = .scaleAspectFit

        let title = UILabel()
        title.text = "No results yet"
        title.font = .systemFont(ofSize: 20, weight: .semibold)
        title.textColor = .label

        let subtitle = UILabel()
        subtitle.text = "Tap Start Scan to analyze your photo library."
        subtitle.font = .systemFont(ofSize: 15, weight: .regular)
        subtitle.textColor = .secondaryLabel
        subtitle.numberOfLines = 0
        subtitle.textAlignment = .center

        container.addSubview(stack)
        stack.translatesAutoresizingMaskIntoConstraints = false
        icon.translatesAutoresizingMaskIntoConstraints = false
        stack.addArrangedSubview(icon)
        stack.addArrangedSubview(title)
        stack.addArrangedSubview(subtitle)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: container.topAnchor, constant: 24),
            stack.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 24),
            stack.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -24),
            stack.bottomAnchor.constraint(equalTo: container.bottomAnchor, constant: -24),
            icon.heightAnchor.constraint(equalToConstant: 64),
            icon.widthAnchor.constraint(equalToConstant: 64)
        ])

        container.isHidden = true
        return container
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBindings()
        animateInitialLoad()
    }
    
    private func setupUI() {
        view.backgroundColor = .clear
        navigationController?.navigationBar.isHidden = true
        
        view.addSubview(photoGroupsView)
        view.addSubview(progressView)
        view.addSubview(actionButtonsView)
        view.addSubview(permissionLabel)
        view.addSubview(emptyStateView)
        
        photoGroupsView.translatesAutoresizingMaskIntoConstraints = false
        progressView.translatesAutoresizingMaskIntoConstraints = false
        actionButtonsView.translatesAutoresizingMaskIntoConstraints = false
        permissionLabel.translatesAutoresizingMaskIntoConstraints = false
        emptyStateView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            photoGroupsView.topAnchor.constraint(equalTo: view.topAnchor),
            photoGroupsView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            photoGroupsView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            photoGroupsView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            progressView.bottomAnchor.constraint(equalTo: actionButtonsView.topAnchor, constant: -40),
            progressView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            progressView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            
            actionButtonsView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -40),
            actionButtonsView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            actionButtonsView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            actionButtonsView.heightAnchor.constraint(equalToConstant: 80),
            
            permissionLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            permissionLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            permissionLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            permissionLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            emptyStateView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            emptyStateView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            emptyStateView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            emptyStateView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
        ])
        
        photoGroupsView.configure(delegate: self, dataSource: self, searchDelegate: self)
        actionButtonsView.delegate = self
    }
    
    private func setupBindings() {
        viewModel.$scanProgress
            .receive(on: DispatchQueue.main)
            .sink { [weak self] progress in
                self?.progressView.updateProgress(progress)
            }
            .store(in: &cancellables)
        
        viewModel.$groupResults
            .receive(on: DispatchQueue.main)
            .sink { [weak self] results in
                self?.updateUI(with: results)
            }
            .store(in: &cancellables)
        
        viewModel.$isScanning
            .receive(on: DispatchQueue.main)
            .sink { [weak self] isScanning in
                self?.actionButtonsView.updateScanButton(isScanning)
            }
            .store(in: &cancellables)
    }
    
    private func updateUI(with results: [GroupResult]) {
        photoGroupsView.reloadData()
        photoGroupsView.updatePageControl(count: results.count, isHidden: results.isEmpty)
        
        let hasResults = !results.isEmpty
        let isScanning = viewModel.isScanning
        
        if hasResults && !isScanning {
            photoGroupsView.showSearchBar()
        }
        
        emptyStateView.isHidden = hasResults || isScanning
        permissionLabel.isHidden = true
    }
    
    private func animateInitialLoad() {
        photoGroupsView.animateInitialLoad()
    }
}

// MARK: - UICollectionViewDataSource
extension ViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewModel.groupResults.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "GroupCell", for: indexPath) as! GroupCell
        let groupResult = viewModel.groupResults[indexPath.item]
        cell.configure(with: groupResult)
        return cell
    }
}

// MARK: - UICollectionViewDelegate
extension ViewController: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let groupResult = viewModel.groupResults[indexPath.item]
        let detailView = GroupDetailView(groupResult: groupResult)
        let hostingController = UIHostingController(rootView: detailView)
        navigationController?.pushViewController(hostingController, animated: true)
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let page = Int(round(scrollView.contentOffset.x / scrollView.frame.width))
    }
}

// MARK: - UICollectionViewDelegateFlowLayout
extension ViewController: UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let screenWidth = UIScreen.main.bounds.width
        let cardWidth = screenWidth - 80
        return CGSize(width: cardWidth, height: 280)
    }
}

// MARK: - ActionButtonsViewDelegate
extension ViewController: ActionButtonsViewDelegate {
    func scanButtonTapped() {
        viewModel.startScan()
    }
    
    func resetButtonTapped() {
        viewModel.resetScan()
        actionButtonsView.showStartButton()
    }
}

// MARK: - PhotoGroupsViewDelegate
extension ViewController: PhotoGroupsViewDelegate {
    func searchTextChanged(_ searchText: String) {
        viewModel.searchGroups(with: searchText)
    }
}
