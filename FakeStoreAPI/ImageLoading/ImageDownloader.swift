//
//  ImageDownloader.swift
//  FakeStoreAPI
//
//  Created by Əsli Namazova on 31.07.26.
//

import UIKit

final class ImageDownloader {
    static let shared = ImageDownloader()

   
    private let memoryCache = NSCache<NSString, UIImage>()
    private let diskQueue = DispatchQueue(label: "ImageDownloader.disk", qos: .utility)
    private lazy var diskDirectory: URL = {
        let base = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask).first!
        let dir = base.appendingPathComponent("ImageDownloaderCache", isDirectory: true)
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        return dir
    }()

    
    private var tasks: [String: URLSessionDataTask] = [:]
    private let tasksLock = NSLock()

    private let session: URLSession = {
        let config = URLSessionConfiguration.default
        config.requestCachePolicy = .reloadIgnoringLocalCacheData
        config.urlCache = nil
        return URLSession(configuration: config)
    }()

    private init() {
        memoryCache.countLimit = 200
        memoryCache.totalCostLimit = 50 * 1024 * 1024
    }

   
    final class Token {
        let key: String
        weak var downloader: ImageDownloader?
        init(key: String, downloader: ImageDownloader) {
            self.key = key
            self.downloader = downloader
        }
        func cancel() { downloader?.cancel(key: key) }
        deinit { cancel() }
    }

    
    @discardableResult
    func loadImage(
        from urlString: String,
        completion: @escaping (UIImage?) -> Void
    ) -> Token? {
        let key = urlString
        if let cached = memoryCache.object(forKey: key as NSString) {
            completion(cached)
            return nil
        }
        loadFromDisk(key: key) { [weak self] image in
            if let image = image {
                self?.memoryCache.setObject(image, forKey: key as NSString)
                completion(image)
                return
            }
           
            self?.download(key: key, urlString: urlString, completion: completion)
        }
        return Token(key: key, downloader: self)
    }

   

    private func loadFromDisk(key: String, completion: @escaping (UIImage?) -> Void) {
        diskQueue.async { [weak self] in
            guard let self = self else { return }
            let fileURL = self.diskFileURL(for: key)
            guard FileManager.default.fileExists(atPath: fileURL.path) else {
                completion(nil)
                return
            }
            let image = UIImage(contentsOfFile: fileURL.path)
            completion(image)
        }
    }

    private func download(
        key: String,
        urlString: String,
        completion: @escaping (UIImage?) -> Void
    ) {
        guard let url = URL(string: urlString) else {
            DispatchQueue.main.async { completion(nil) }
            return
        }
        let task = session.dataTask(with: url) { [weak self] data, _, _ in
            guard let self = self else { return }
            self.tasksLock.lock()
            self.tasks.removeValue(forKey: key)
            self.tasksLock.unlock()

            guard let data = data, let image = UIImage(data: data) else {
                DispatchQueue.main.async { completion(nil) }
                return
            }
            self.memoryCache.setObject(image, forKey: key as NSString)
            self.writeToDisk(key: key, data: data)
            DispatchQueue.main.async { completion(image) }
        }

        tasksLock.lock()
        tasks[key] = task
        tasksLock.unlock()
        task.resume()
    }

    private func cancel(key: String) {
        tasksLock.lock()
        let task = tasks.removeValue(forKey: key)
        tasksLock.unlock()
        task?.cancel()
    }

    private func writeToDisk(key: String, data: Data) {
        diskQueue.async { [weak self] in
            guard let self = self else { return }
            try? data.write(to: self.diskFileURL(for: key), options: .atomic)
        }
    }

    private func diskFileURL(for key: String) -> URL {
        let safe = key.addingPercentEncoding(
            withAllowedCharacters: .alphanumerics
        ) ?? UUID().uuidString
        return diskDirectory.appendingPathComponent(safe)
    }

    func clearCaches() {
        memoryCache.removeAllObjects()
        try? FileManager.default.removeItem(at: diskDirectory)
    }
}
