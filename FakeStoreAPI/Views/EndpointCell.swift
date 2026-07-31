//
//  EndpointCell.swift
//  FakeStoreAPI
//
//  Created by Əsli Namazova on 28.07.26.
//

import UIKit
import SnapKit

final class EndpointCell: UITableViewCell {
    static let reuseID = "EndpointCell"

    private let titleLabel = UILabel()
    private let subtitleLabel = UILabel()
    private let badgeLabel = UILabel()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: .default, reuseIdentifier: reuseIdentifier)
        accessoryType = .disclosureIndicator
        setupLabels()
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    private func setupLabels() {
        titleLabel.font = .preferredFont(forTextStyle: .headline)
        titleLabel.numberOfLines = 1
        subtitleLabel.font = .preferredFont(forTextStyle: .subheadline)
        subtitleLabel.textColor = .secondaryLabel
        subtitleLabel.numberOfLines = 2

        badgeLabel.font = .systemFont(ofSize: 10, weight: .semibold)
        badgeLabel.textColor = .white
        badgeLabel.backgroundColor = .systemBlue
        badgeLabel.textAlignment = .center
        badgeLabel.layer.cornerRadius = 4
        badgeLabel.layer.masksToBounds = true
        badgeLabel.setContentHuggingPriority(.required, for: .horizontal)

        let textStack = UIStackView(arrangedSubviews: [titleLabel, subtitleLabel])
        textStack.axis = .vertical
        textStack.spacing = 2

        let hStack = UIStackView(arrangedSubviews: [textStack, badgeLabel])
        hStack.axis = .horizontal
        hStack.alignment = .center
        hStack.spacing = 8

        contentView.addSubview(hStack)

        hStack.snp.makeConstraints { make in
            make.edges.equalTo(contentView.layoutMarginsGuide)
        }
        badgeLabel.snp.makeConstraints { make in
            make.height.equalTo(18)
            make.width.greaterThanOrEqualTo(24)
        }
    }

    func configure(with kind: EndpointKind) {
        titleLabel.text = kind.displayName
        subtitleLabel.text = kind.summary
        let n = (EndpointKind.allCases.firstIndex(of: kind) ?? 0) + 1
        badgeLabel.text = "  \(n)  "
        badgeLabel.backgroundColor = kind.hasImagePreview ? .systemPurple : .systemBlue
    }
}
