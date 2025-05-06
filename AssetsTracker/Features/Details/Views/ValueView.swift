//
//  ValueView.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 08.04.25.
//

import UIKit

final class ValueView: UIView {
    
    var captionText: String? {
        didSet {
            captionLabel.text = captionText
        }
    }
    
    var valueText: String? {
        didSet {
            valueLabel.text = valueText
        }
    }
    
    private let captionLabel = UILabel()
    private let valueLabel = UILabel()
    
    init() {
        super.init(frame: .zero)
        
        layoutUI()
        styleUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func layoutUI() {
        captionLabel.translatesAutoresizingMaskIntoConstraints = false
        valueLabel.translatesAutoresizingMaskIntoConstraints = false
        
        addSubview(captionLabel)
        addSubview(valueLabel)
        
        NSLayoutConstraint.activate([
            captionLabel.topAnchor.constraint(equalTo: topAnchor),
            captionLabel.leadingAnchor.constraint(equalTo: leadingAnchor),
            captionLabel.trailingAnchor.constraint(equalTo: trailingAnchor),
            
            valueLabel.topAnchor.constraint(equalTo: captionLabel.bottomAnchor, constant: 4),
            valueLabel.leadingAnchor.constraint(equalTo: leadingAnchor),
            valueLabel.trailingAnchor.constraint(equalTo: trailingAnchor),
            valueLabel.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }
    
    private func styleUI() {
        captionLabel.font = .preferredFont(forTextStyle: .caption1)
        captionLabel.textColor = .secondaryLabel
        
        valueLabel.font = .preferredFont(forTextStyle: .title1)
    }
}
