//
//  PasswordViewController.swift
//  BundleSandboxFileManager
//
//  Created by Toha Shilin on 20.11.25.
//

import UIKit

enum PasswordMode {
    case createNew
    case enterExisting
}

class PasswordViewController: UIViewController {

    var mode: PasswordMode = .createNew

    var setupPassword: ((String) -> Void)?
    var onSuccess: (() -> Void)?

    private var tapIteration = 0
    private var tempPassword: String?
    private let settings = SettingsStore()

    private lazy var passwordField: UITextField = {
        let textField = UITextField()
        textField.backgroundColor = .systemGray5
        textField.placeholder = "Введите пароль"
        textField.isSecureTextEntry = true
        textField.translatesAutoresizingMaskIntoConstraints = false
        return textField
    }()

    private lazy var button: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.layer.cornerRadius = 8
        button.backgroundColor = .systemGray3
        button.setTitle("", for: .normal)
        button.addTarget(self, action: #selector(tapButton), for: .touchUpInside)
        return button
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        view.addSubview(passwordField)
        view.addSubview(button)
        setupConstraints()
        updateTitle()
    }

    private func updateTitle() {
        switch mode {
        case .createNew:
            button.setTitle(tapIteration == 0 ? "Создать пароль" : "Повторите пароль", for: .normal)
        case .enterExisting:
            button.setTitle("Введите пароль", for: .normal)
        }
    }

    @objc private func tapButton() {
        guard let text = passwordField.text, text.count >= 4 else {
            showError("Пароль должен быть минимум 4 символа")
            return
        }

        switch mode {

        case .createNew:
            handleCreatePassword(text)

        case .enterExisting:
            handleEnterPassword(text)
        }
    }

    private func handleCreatePassword(_ text: String) {
        if tapIteration == 0 {
            tempPassword = text
            tapIteration = 1
            passwordField.text = ""
            updateTitle()
        } else {
            if text == tempPassword {
                setupPassword?(text)
                onSuccess?()
            } else {
                showError("Пароли не совпадают")
            }
            tapIteration = 0
            passwordField.text = ""
            updateTitle()
        }
    }

    private func handleEnterPassword(_ text: String) {
        if settings.checkPassword(text) {
            onSuccess?()
        } else {
            showError("Неверный пароль")
        }
    }

    private func showError(_ message: String) {
        let alert = UIAlertController(title: "Ошибка", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    private func setupConstraints() {
        let safe = view.safeAreaLayoutGuide
        NSLayoutConstraint.activate([
            passwordField.centerYAnchor.constraint(equalTo: safe.centerYAnchor),
            passwordField.leadingAnchor.constraint(equalTo: safe.leadingAnchor, constant: 40),
            passwordField.trailingAnchor.constraint(equalTo: safe.trailingAnchor, constant: -40),
            passwordField.heightAnchor.constraint(equalToConstant: 44),

            button.topAnchor.constraint(equalTo: passwordField.bottomAnchor, constant: 20),
            button.leadingAnchor.constraint(equalTo: passwordField.leadingAnchor),
            button.trailingAnchor.constraint(equalTo: passwordField.trailingAnchor),
            button.heightAnchor.constraint(equalToConstant: 44)
        ])
    }
}
