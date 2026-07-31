//
//  SceneDelegate.swift
//  FakeStoreAPI
//
//  Created by Əsli Namazova on 30.07.26.
//

import UIKit

final class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {
        guard let windowScene = scene as? UIWindowScene else { return }
        let window = UIWindow(windowScene: windowScene)

        let list = EndpointListViewController()
        let nav = UINavigationController(rootViewController: list)
        nav.navigationBar.prefersLargeTitles = true

        window.rootViewController = nav
        self.window = window
        window.makeKeyAndVisible()
    }
}
