//
//  DetailViewController.swift
//  FakeStoreAPI
//
//  Created by Əsli Namazova on 30.07.26.
//


import UIKit
import SnapKit

final class DetailViewController: UIViewController {

   
    private let endpoint: EndpointKind

    
    private let urlSessionClosure = URLSessionClosureNetworkManager()
    private let urlSessionAsync   = URLSessionAsyncNetworkManager()
    private let alamofireClosure  = AlamofireClosureNetworkManager()
    private let alamofireAsync    = AlamofireAsyncNetworkManager()

    private var allStrategies: [NetworkStrategy] {
        [urlSessionClosure, urlSessionAsync, alamofireClosure, alamofireAsync]
    }

   
    private let strategyControl = UISegmentedControl()
    private let imageLibraryControl = UISegmentedControl()
    private let activityIndicator = UIActivityIndicatorView(style: .large)
    private let countLabel = UILabel()
    private let tableView = UITableView(frame: .zero, style: .plain)

    
    private var rows: [RowDisplayable] = [] {
        didSet { tableView.reloadData() }
    }
    private var imageLoaderChoice: ImageLoaderChoice = .kingfisher

    init(endpoint: EndpointKind) {
        self.endpoint = endpoint
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

   

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        title = endpoint.displayName
        setupUI()
        triggerFetch()
    }

    

    private func setupUI() {
        
        for (i, s) in allStrategies.enumerated() {
            strategyControl.insertSegment(withTitle: shortName(for: s.name), at: i, animated: false)
        }
        strategyControl.selectedSegmentIndex = 0
        strategyControl.addTarget(self, action: #selector(triggerFetch), for: .valueChanged)

        
        imageLibraryControl.insertSegment(withTitle: "Custom+Cache", at: 0, animated: false)
        imageLibraryControl.insertSegment(withTitle: "Kingfisher", at: 1, animated: false)
        imageLibraryControl.insertSegment(withTitle: "SDWebImage", at: 2, animated: false)
        imageLibraryControl.selectedSegmentIndex = 1
        imageLibraryControl.addTarget(self, action: #selector(imageLibraryChanged), for: .valueChanged)
        imageLibraryControl.isHidden = !endpoint.hasImagePreview

       
        countLabel.font = .preferredFont(forTextStyle: .caption1)
        countLabel.textColor = .secondaryLabel
        countLabel.textAlignment = .center
        countLabel.text = " "

        
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(ResultRowCell.self, forCellReuseIdentifier: ResultRowCell.reuseID)
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 72

        activityIndicator.hidesWhenStopped = true
        activityIndicator.color = .label

        let controlsStack = UIStackView(arrangedSubviews: [
            strategyControl, imageLibraryControl, countLabel
        ])
        controlsStack.axis = .vertical
        controlsStack.spacing = 6

        view.addSubview(controlsStack)
        view.addSubview(tableView)
        view.addSubview(activityIndicator)

        controlsStack.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(8)
            make.leading.trailing.equalTo(view.layoutMarginsGuide)
        }

        tableView.snp.makeConstraints { make in
            make.top.equalTo(controlsStack.snp.bottom).offset(8)
            make.leading.trailing.equalToSuperview()
            make.bottom.equalTo(view.safeAreaLayoutGuide)
        }

        activityIndicator.snp.makeConstraints { make in
            make.center.equalToSuperview()
        }
    }

    private func shortName(for full: String) -> String {
        switch full {
        case "URLSession (closure)":     return "URL · closure"
        case "URLSession (async/await)": return "URL · async"
        case "Alamofire (closure)":      return "AF · closure"
        case "Alamofire (async/await)":  return "AF · async"
        default: return full
        }
    }

    

    @objc private func triggerFetch() {
        let strategy = allStrategies[strategyControl.selectedSegmentIndex]
        guard let url = APIConfig.url(for: endpoint) else {
            showAlert("Invalid URL")
            return
        }

        setLoading(true)
        Task { [weak self] in
            guard let self = self else { return }
            do {
                let data = try await strategy.fetchData(from: url)
                let decodedRows = try self.decodeRows(from: data)
                await MainActor.run {
                    self.setLoading(false)
                    self.rows = decodedRows
                    self.countLabel.text = "\(decodedRows.count) nəticə göstərilir (API səhifələmə: ilk səhifə, \(EndpointKindPageSize) /səhifə)"
                }
            } catch let err as NetworkError {
                await MainActor.run {
                    self.setLoading(false)
                    self.rows = []
                    self.showAlert(err.localizedDescription)
                }
            } catch {
                await MainActor.run {
                    self.setLoading(false)
                    self.rows = []
                    self.showAlert(NetworkError.decodingFailed(error.localizedDescription).localizedDescription)
                }
            }
        }
    }

    
    private func decodeRows(from data: Data) throws -> [RowDisplayable] {
        switch endpoint {
        case .users:           return try JSONHelper.decoder.decode(UserListResponse.self, from: data).data
        case .wishlists:       return try JSONHelper.decoder.decode(WishlistListResponse.self, from: data).data
        case .products:        return try JSONHelper.decoder.decode(ProductListResponse.self, from: data).data
        case .categories:      return try JSONHelper.decoder.decode(CategoryListResponse.self, from: data).data
        case .reviews:         return try JSONHelper.decoder.decode(ReviewListResponse.self, from: data).data
        case .amazonproducts:  return try JSONHelper.decoder.decode(AmazonProductListResponse.self, from: data).data
        case .walmartproducts: return try JSONHelper.decoder.decode(WalmartProductListResponse.self, from: data).data
        case .orders:          return try JSONHelper.decoder.decode(OrderListResponse.self, from: data).data
        case .carts:           return try JSONHelper.decoder.decode(CartListResponse.self, from: data).data
        case .payments:        return try JSONHelper.decoder.decode(PaymentListResponse.self, from: data).data
        case .coupons:         return try JSONHelper.decoder.decode(CouponListResponse.self, from: data).data
        case .posts:           return try JSONHelper.decoder.decode(PostListResponse.self, from: data).data
        case .comments:        return try JSONHelper.decoder.decode(CommentListResponse.self, from: data).data
        case .photos:          return try JSONHelper.decoder.decode(PhotoListResponse.self, from: data).data
        case .todos:           return try JSONHelper.decoder.decode(TodoListResponse.self, from: data).data
        case .notifications:   return try JSONHelper.decoder.decode(NotificationListResponse.self, from: data).data
        }
    }

    
    private func setLoading(_ on: Bool) {
        if on {
            activityIndicator.startAnimating()
            strategyControl.isEnabled = false
            imageLibraryControl.isEnabled = false
            countLabel.text = "Yüklənir…"
        } else {
            activityIndicator.stopAnimating()
            strategyControl.isEnabled = true
            imageLibraryControl.isEnabled = true
        }
    }

    private func showAlert(_ message: String) {
        let alert = UIAlertController(title: "Xəta", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Yenidən cəhd et", style: .default) { [weak self] _ in
            self?.triggerFetch()
        })
        alert.addAction(UIAlertAction(title: "Bağla", style: .cancel))
        present(alert, animated: true)
    }

    

    @objc private func imageLibraryChanged() {
        switch imageLibraryControl.selectedSegmentIndex {
        case 0: imageLoaderChoice = .customDownloader
        case 1: imageLoaderChoice = .kingfisher
        case 2: imageLoaderChoice = .sdWebImage
        default: break
        }
        tableView.reloadData()
    }
}



extension DetailViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        rows.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: ResultRowCell.reuseID, for: indexPath) as! ResultRowCell
        cell.imageLoaderChoice = imageLoaderChoice
        cell.configure(with: rows[indexPath.row])
        return cell
    }
}

private let EndpointKindPageSize = 20
