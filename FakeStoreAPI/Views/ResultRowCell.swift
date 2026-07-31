//
//  ResultRowCell.swift
//  FakeStoreAPI
//
//  Created by Əsli Namazova on 28.07.26.
//

import UIKit
import SnapKit

final class ResultRowCell: UITableViewCell {
    static let reuseID = "ResultRowCell"

    private let thumbnail = UIImageView()
    private let titleLabel = UILabel()
    private let subtitleLabel = UILabel()

    
    var imageLoaderChoice: ImageLoaderChoice = .kingfisher

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: .default, reuseIdentifier: reuseIdentifier)
        setup()
    }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    private func setup() {
        thumbnail.contentMode = .scaleAspectFill
        thumbnail.clipsToBounds = true
        thumbnail.layer.cornerRadius = 8
        thumbnail.backgroundColor = .secondarySystemBackground

        titleLabel.font = .preferredFont(forTextStyle: .headline)
        titleLabel.numberOfLines = 2

        subtitleLabel.font = .preferredFont(forTextStyle: .footnote)
        subtitleLabel.textColor = .secondaryLabel
        subtitleLabel.numberOfLines = 0

        let textStack = UIStackView(arrangedSubviews: [titleLabel, subtitleLabel])
        textStack.axis = .vertical
        textStack.spacing = 3

        let hStack = UIStackView(arrangedSubviews: [thumbnail, textStack])
        hStack.axis = .horizontal
        hStack.alignment = .top
        hStack.spacing = 10

        contentView.addSubview(hStack)

        hStack.snp.makeConstraints { make in
            make.top.equalTo(contentView.layoutMarginsGuide).offset(4)
            make.bottom.equalTo(contentView.layoutMarginsGuide).offset(-4)
            make.leading.trailing.equalTo(contentView.layoutMarginsGuide)
        }
        thumbnail.snp.makeConstraints { make in
            make.width.height.equalTo(56)
        }
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        thumbnail.image = nil
        thumbnail.isHidden = true
    }

    func configure(with item: RowDisplayable) {
        titleLabel.text = item.rowTitle
        subtitleLabel.text = item.rowSubtitle

        guard let urlString = item.rowImageURLString else {
            thumbnail.isHidden = true
            return
        }
        thumbnail.isHidden = false
        switch imageLoaderChoice {
        case .customDownloader:
            
            ImageDownloader.shared.loadImage(from: urlString) { [weak self] image in
                self?.thumbnail.image = image
            }
        case .kingfisher, .sdWebImage:
           
            KingfisherLoader.shared.load(urlString, into: thumbnail, placeholder: nil)
        }
    }
}


enum ImageLoaderChoice {
    case customDownloader
    case kingfisher
    case sdWebImage
}
