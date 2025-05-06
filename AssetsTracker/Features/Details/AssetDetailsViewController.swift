//
//  AssetDetailsViewController.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 05.04.25.
//

import UIKit
import SwiftUI

final class AssetDetailsViewController: UIViewController {
    
    private let stackView = UIStackView()
    private let nameLabel = UILabel()
    private let symbolLabel = UILabel()
    private let priceView = ValueView()
    private let marketCapView = ValueView()
    
    private let viewModel: AssetDetailsViewModel
    
    init(viewModel: AssetDetailsViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Details"

        setupUI()
        layoutUI()
        styleUI()
    }
    
    // MARK: - UI
    
    private func setupUI() {
        stackView.axis = .vertical
        stackView.spacing = 16
        stackView.alignment = .leading
        stackView.distribution = .fill
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        nameLabel.text = viewModel.name
        symbolLabel.text = viewModel.symbol
        
        priceView.captionText = "Price".localizedUppercase
        priceView.valueText = viewModel.price.formattedPrice
        
        marketCapView.captionText = "Market Cap".localizedUppercase
        marketCapView.valueText = viewModel.marketCap.formattedPrice
    }
    
    private func layoutUI() {
        view.addSubview(stackView)
        
        [nameLabel, symbolLabel, priceView, marketCapView].forEach {
            $0.setContentHuggingPriority(.defaultHigh, for: .vertical)
            stackView.addArrangedSubview($0)
        }
        
        // Fill blank space
        let spacer = UIView()
        spacer.setContentHuggingPriority(.defaultLow, for: .vertical)
        stackView.addArrangedSubview(spacer)
  
        let spacing: CGFloat = 16
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: spacing),
            stackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: spacing),
            stackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -spacing),
            stackView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -spacing)
        ])
    }
    
    private func styleUI() {
        nameLabel.font = .preferredFont(forTextStyle: .largeTitle)
        symbolLabel.font = .preferredFont(forTextStyle: .subheadline)
    }
}

// MARK: - SwiftUI wrapper

struct AssetDetailsView: UIViewControllerRepresentable {
    
    let asset: Asset
    let rate: Rate?
    
    func makeUIViewController(context: Context) -> AssetDetailsViewController {
        let viewModel = AssetDetailsViewModel(asset: asset, rate: rate)
        let detailsVC = AssetDetailsViewController(viewModel: viewModel)
        return detailsVC
    }
    
    func updateUIViewController(_ uiViewController: AssetDetailsViewController, context: Context) {
    }
}

#Preview {
    AssetDetailsView(asset: .fixture(), rate: .fixture())
}
