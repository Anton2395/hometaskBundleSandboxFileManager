//
//  SettingsViewController.swift
//  BundleSandboxFileManager
//
//  Created by Toha Shilin on 22.11.25.
//

import UIKit

final class SettingsViewController: UITableViewController {

    var settings: SettingsStore!
    var onPasswordChange: (() -> Void)?

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Настройки"
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
    }

    override func numberOfSections(in tableView: UITableView) -> Int { 1 }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { 2 }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)

        switch indexPath.row {
        case 0:
            cell.textLabel?.text = "Алфавитная сортировка"
            let sw = UISwitch()
            sw.isOn = settings.userDefaultsPath.bool(forKey: "sortAZ")
            sw.addTarget(self, action: #selector(changeSort(_:)), for: .valueChanged)
            cell.accessoryView = sw

        case 1:
            cell.textLabel?.text = "Поменять пароль"
            cell.accessoryType = .disclosureIndicator

        default: break
        }

        return cell
    }

    @objc func changeSort(_ sw: UISwitch) {
        settings.userDefaultsPath.set(sw.isOn, forKey: "sortAZ")
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if indexPath.row == 1 {
            settings.clearPassword()
            onPasswordChange?()
        }
    }
}
