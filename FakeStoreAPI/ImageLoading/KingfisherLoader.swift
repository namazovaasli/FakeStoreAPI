//
//  KingfisherLoader.swift
//  FakeStoreAPI
//
//  Created by Əsli Namazova on 31.07.26.
//

import UIKit


#if false
import SDWebImage
#endif

import Kingfisher

enum ImageLibrary {
    case kingfisher
    case sdWebImage
}

final class KingfisherLoader {
    static let shared = KingfisherLoader(library: .kingfisher)

    private let library: ImageLibrary
    private init(library: ImageLibrary) {
        self.library = library
    }

   
    @MainActor func load(_ urlString: String?, into imageView: UIImageView, placeholder: UIImage? = nil) {
        guard let urlString = urlString, let url = URL(string: urlString) else {
            imageView.image = placeholder
            return
        }
        switch library {
        case .kingfisher:
            let opts: KingfisherOptionsInfo = [
                .transition(.fade(0.2)),
                .cacheOriginalImage,
                .scaleFactor(UIScreen.main.scale)
            ]
            imageView.kf.setImage(
                with: url,
                placeholder: placeholder,
                options: opts
            )
        case .sdWebImage:
            #if false
            imageView.sd_setImage(with: url, placeholderImage: placeholder)
            #else
            
            imageView.kf.setImage(
                with: url,
                placeholder: placeholder,
                options: [.transition(.fade(0.2))]
            )
            #endif
        }
    }

    func clearCache() {
        switch library {
        case .kingfisher:
            ImageCache.default.clearMemoryCache()
            ImageCache.default.clearDiskCache()
        case .sdWebImage:
            #if false
            SDImageCache.shared.clearMemory()
            SDImageCache.shared.clearDisk()
            #endif
        }
    }
}
