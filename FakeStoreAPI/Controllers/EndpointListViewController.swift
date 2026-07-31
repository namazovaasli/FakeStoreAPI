//
//  EndpointListViewController.swift
//  FakeStoreAPI
//
//  Created by Əsli Namazova on 30.07.26.
//

import UIKit
import SnapKit

final class EndpointListViewController: UIViewController {

    private let tableView = UITableView(frame: .zero, style: .insetGrouped)
    private let endpoints: [EndpointKind] = EndpointKind.allCases

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "FakeStore API"
        view.backgroundColor = .systemBackground
        setupTable()
    }

    private func setupTable() {
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(EndpointCell.self, forCellReuseIdentifier: EndpointCell.reuseID)
        view.addSubview(tableView)

        tableView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }
}


extension EndpointListViewController: UITableViewDataSource, UITableViewDelegate {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        endpoints.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(
            withIdentifier: EndpointCell.reuseID,
            for: indexPath
        ) as! EndpointCell
        cell.configure(with: endpoints[indexPath.row])
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let endpoint = endpoints[indexPath.row]
        let detail = DetailViewController(endpoint: endpoint)
        navigationController?.pushViewController(detail, animated: true)
    }
}
