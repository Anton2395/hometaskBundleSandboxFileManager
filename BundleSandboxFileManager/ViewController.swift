//
//  ViewController.swift
//  BundleSandboxFileManager
//
//  Created by Toha Shilin on 17.11.25.
//

import UIKit

class ViewController: UIViewController {
    let FM = FileManagerModel()
    var settings: SettingsStore?
    private var sortedItems: [String] {
        let sortAZ = settings?.userDefaultsPath.bool(forKey: "sortAZ") ?? true
        let items = FM.items.sorted()
        return sortAZ ? items : Array(items.reversed())
    }
    
    private var tableView: UITableView = {
        let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        return tableView
    }()
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        tableView.reloadData()
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        view.addSubview(tableView)
        navigationController?.isNavigationBarHidden = false
        let addImageButton = UIBarButtonItem(title: "Image", style: .plain, target: self, action: #selector(tapAddImage))
        navigationItem.rightBarButtonItems = [addImageButton]
        tuneTable()
    }
    
    func tuneTable() {
        tableView.dataSource = self
        tableView.delegate = self
        let safeArea = view.safeAreaLayoutGuide
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: safeArea.topAnchor),
            tableView.trailingAnchor.constraint(equalTo: safeArea.trailingAnchor),
            tableView.leadingAnchor.constraint(equalTo: safeArea.leadingAnchor),
            tableView.bottomAnchor.constraint(equalTo: safeArea.bottomAnchor)
        ])
    }
    
    @objc func tapAddImage() {
        let imagePicker = UIImagePickerController()
        imagePicker.allowsEditing = false
        imagePicker.delegate = self
        present(imagePicker, animated: true)
    }

}

extension ViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return sortedItems.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell()
        var config = UIListContentConfiguration.cell()
        config.text = sortedItems[indexPath.row]
        cell.contentConfiguration = config
        cell.accessoryType = .none
        return cell
    }
}

extension ViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        return true
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            FM.del(index: indexPath.row)
            tableView.reloadData()
        }
    }
}

extension ViewController: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        dismiss(animated: true)
        guard let image = info[.originalImage] as? UIImage else { return }
        let imageName = UUID().uuidString
        print(imageName)
        FM.addImage(image: image, title: imageName)
        tableView.reloadData()
    }
}

