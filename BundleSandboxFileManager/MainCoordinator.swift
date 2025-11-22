//
//  MainCoordinator.swift
//  BundleSandboxFileManager
//
//  Created by Toha Shilin on 20.11.25.
//
import UIKit

final class MainCoordinator {
    var navigationController: UINavigationController
    private let settings = SettingsStore()

    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
        self.navigationController.isNavigationBarHidden = true
    }

    func start() {
        showPasswordScreen()
    }

    private func showPasswordScreen() {
        let vc = PasswordViewController()
        vc.mode = settings.isProtected ? .enterExisting : .createNew
        vc.onSuccess = { [weak self] in
            self?.showTabBar()
        }
        vc.setupPassword = { [weak self] newPassword in
            self?.settings.setPassword(newPassword)
        }
        navigationController.setViewControllers([vc], animated: false)
    }

    private func showTabBar() {
        let tabBar = UITabBarController()

        let fileVC = ViewController()
        fileVC.settings = settings
        fileVC.tabBarItem = UITabBarItem(title: "Файлы", image: UIImage(systemName: "folder"), tag: 0)

        let settingsVC = SettingsViewController()
        settingsVC.settings = settings
        settingsVC.onPasswordChange = { [weak self] in
            self?.showPasswordScreen()
        }
        settingsVC.tabBarItem = UITabBarItem(title: "Настройки", image: UIImage(systemName: "gear"), tag: 1)

        tabBar.viewControllers = [
            UINavigationController(rootViewController: fileVC),
            UINavigationController(rootViewController: settingsVC)
        ]

        navigationController.setViewControllers([tabBar], animated: true)
    }
}
