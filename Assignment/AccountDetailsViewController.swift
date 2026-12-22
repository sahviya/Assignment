
//
//  AccountDetailsViewController.swift
//  Assignment
//
//  Created by Sahviya on 22/12/26.
//

import UIKit
import CoreData

class AccountDetailsViewController: UIViewController {

    let nameLabel = UILabel()
    let balanceLabel = UILabel()
    let typeLabel = UILabel()

    let editButton = UIButton(type: .system)
    let deleteButton = UIButton(type: .system)
    let backgroundImageView = UIImageView()

    var account: Account?

    // Getting the Core Data context
    let context = (UIApplication.shared.delegate as! AppDelegate)
        .persistentContainer.viewContext

    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
        displayAccountDetails()
        setupBackground()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)

        displayAccountDetails()
    }

    func setupUI() {

//view.backgroundColor = .white

        backgroundImageView.image = UIImage(named: "bgBank")
        backgroundImageView.contentMode = .scaleAspectFill
        backgroundImageView.clipsToBounds = true
        backgroundImageView.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(backgroundImageView)
        view.sendSubviewToBack(backgroundImageView)

        NSLayoutConstraint.activate([
            backgroundImageView.topAnchor.constraint(equalTo: view.topAnchor),
            backgroundImageView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            backgroundImageView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backgroundImageView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
        title = "Account Details"

        nameLabel.font = .boldSystemFont(ofSize: 26)
        balanceLabel.font = .systemFont(ofSize: 22)
        typeLabel.font = .systemFont(ofSize: 18)

        nameLabel.textAlignment = .center
        balanceLabel.textAlignment = .center
        typeLabel.textAlignment = .center

        // Edit Button
        editButton.setTitle("Edit Account", for: .normal)
        editButton.titleLabel?.font = .boldSystemFont(ofSize: 18)

        // Delete Button
        deleteButton.setTitle("Delete Account", for: .normal)
        deleteButton.titleLabel?.font = .boldSystemFont(ofSize: 18)
        deleteButton.setTitleColor(.systemRed, for: .normal)

        // Adding components to the main view
        view.addSubview(nameLabel)
        view.addSubview(balanceLabel)
        view.addSubview(typeLabel)
        view.addSubview(editButton)
        view.addSubview(deleteButton)

        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        balanceLabel.translatesAutoresizingMaskIntoConstraints = false
        typeLabel.translatesAutoresizingMaskIntoConstraints = false
        editButton.translatesAutoresizingMaskIntoConstraints = false
        deleteButton.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([

            nameLabel.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor,
                constant: 100
            ),

            nameLabel.centerXAnchor.constraint(
                equalTo: view.centerXAnchor
            ),

            balanceLabel.topAnchor.constraint(
                equalTo: nameLabel.bottomAnchor,
                constant: 30
            ),

            balanceLabel.centerXAnchor.constraint(
                equalTo: view.centerXAnchor
            ),

            typeLabel.topAnchor.constraint(
                equalTo: balanceLabel.bottomAnchor,
                constant: 20
            ),

            typeLabel.centerXAnchor.constraint(
                equalTo: view.centerXAnchor
            ),

            editButton.topAnchor.constraint(
                equalTo: typeLabel.bottomAnchor,
                constant: 40
            ),

            editButton.centerXAnchor.constraint(
                equalTo: view.centerXAnchor
            ),

            deleteButton.topAnchor.constraint(
                equalTo: editButton.bottomAnchor,
                constant: 20
            ),

            deleteButton.centerXAnchor.constraint(
                equalTo: view.centerXAnchor
            )

        ])

        // Calling editAccountTapped when Edit is clicked
        editButton.addTarget(
            self,
            action: #selector(editAccountTapped),
            for: .touchUpInside
        )

        // Calling deleteAccountTapped when Delete is clicked
        deleteButton.addTarget(
            self,
            action: #selector(deleteAccountTapped),
            for: .touchUpInside
        )
    }

    func displayAccountDetails() {

        guard let account = account else { return }

        nameLabel.text = account.name
        balanceLabel.text = "Balance: ₹\(account.balance)"
        typeLabel.text = "Account Type: \(account.accountType ?? "")"
    }

    // MARK: - Edit Account

    @objc func editAccountTapped() {

        let editVC = AddAccountViewController()
        editVC.accountToEdit = account

        navigationController?.pushViewController(
            editVC,
            animated: true
        )
    }

    // MARK: - Delete Account

    @objc func deleteAccountTapped() {

        let alert = UIAlertController(
            title: "Delete Account",
            message: "Are you sure you want to delete this account?",
            preferredStyle: .alert
        )

        alert.addAction(
            UIAlertAction(title: "Cancel", style: .cancel)
        )

        alert.addAction(
            UIAlertAction(title: "Delete", style: .destructive) { _ in

                guard let account = self.account else { return }

                self.context.delete(account)

                do {
                    try self.context.save()

                    self.navigationController?.popViewController(
                        animated: true
                    )

                } catch {
                    print("Error deleting account: \(error)")
                }
            }
        )

        present(alert, animated: true)
    }
    
    func setupBackground() {
        backgroundImageView.image = UIImage(named: "BgBank3")
        backgroundImageView.contentMode = .scaleAspectFill
        backgroundImageView.clipsToBounds = true
        backgroundImageView.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(backgroundImageView)
        view.sendSubviewToBack(backgroundImageView)

        NSLayoutConstraint.activate([
            backgroundImageView.topAnchor.constraint(equalTo: view.topAnchor),
            backgroundImageView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            backgroundImageView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backgroundImageView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
    }
}
