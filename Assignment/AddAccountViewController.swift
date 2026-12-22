//AddAccountViewController.swift
//  Assignment
//
//  Created by Sahviya on 22/12/26.
//



import UIKit
import CoreData

class AddAccountViewController: UIViewController {

    // Text Fields

    let accountHolderField = UITextField()
    let bankNameField = UITextField()
    let nameField = UITextField()
    let balanceField = UITextField()
    let backgroundImageView = UIImageView()
    //Account Type

    let accountTypeSegmentTitles = UISegmentedControl(
        items: ["Savings", "Current"]
    )

    let saveButton = UIButton(type: .system)

    var accountToEdit: Account?

    // Core Data Context

    let context = (UIApplication.shared.delegate as! AppDelegate)
        .persistentContainer.viewContext

    //View Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()

        setupForm()
        addFormComponents()
        setupBackground()
        

        title = "Add Account"
        navigationController?.navigationBar.titleTextAttributes = [
            .foregroundColor: UIColor.white
        ]

        // Fill existing account details when editing

        if let account = accountToEdit {

            title = "Edit Account"

            accountHolderField.text = account.accountHolderName
            bankNameField.text = account.bankName
            nameField.text = account.name
            balanceField.text = String(account.balance)

            for index in 0..<accountTypeSegmentTitles.numberOfSegments {

                if accountTypeSegmentTitles.titleForSegment(at: index) == account.accountType {
                    accountTypeSegmentTitles.selectedSegmentIndex = index
                    break
                }
            }

            saveButton.setTitle("Update Account", for: .normal)
        }
    }

    // Setup Form

    func setupForm() {

        view.backgroundColor = .systemGroupedBackground
        title = "Add Account"

        // Account Holder Name

        accountHolderField.placeholder = "Enter account holder name"
        accountHolderField.borderStyle = .roundedRect

        // Bank Name

        bankNameField.placeholder = "Enter bank name"
        bankNameField.borderStyle = .roundedRect

        // Account Name

        nameField.placeholder = "Enter account name (Eg: SBI Savings)"
        nameField.borderStyle = .roundedRect

        // Initial Balance

        balanceField.placeholder = "Enter initial balance"
        balanceField.borderStyle = .roundedRect
        balanceField.keyboardType = .decimalPad

        // Account Type

        accountTypeSegmentTitles.selectedSegmentIndex = 0
        accountTypeSegmentTitles.selectedSegmentTintColor = .systemBlue

        // Save Button

        saveButton.setTitle("Save Account", for: .normal)
        saveButton.titleLabel?.font = .boldSystemFont(ofSize: 18)
        saveButton.backgroundColor = .systemBlue
        saveButton.setTitleColor(.white, for: .normal)
        saveButton.layer.cornerRadius = 12

        saveButton.addTarget(
            self,
            action: #selector(saveButtonTapped),
            for: .touchUpInside
        )
    }

    // MARK: - Add Components

    func addFormComponents() {

        // Arrange all fields vertically

        let stack = UIStackView(arrangedSubviews: [
            accountHolderField,
            bankNameField,
            nameField,
            accountTypeSegmentTitles,
            balanceField,
            saveButton
        ])

        stack.axis = .vertical
        stack.spacing = 20
        stack.alignment = .fill
        stack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stack)

        // Auto Layout

        accountHolderField.translatesAutoresizingMaskIntoConstraints = false
        bankNameField.translatesAutoresizingMaskIntoConstraints = false
        nameField.translatesAutoresizingMaskIntoConstraints = false
        balanceField.translatesAutoresizingMaskIntoConstraints = false
        accountTypeSegmentTitles.translatesAutoresizingMaskIntoConstraints = false
        saveButton.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([

            stack.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor,
                constant: 30
            ),

            stack.leadingAnchor.constraint(
                equalTo: view.leadingAnchor,
                constant: 25
            ),

            stack.trailingAnchor.constraint(
                equalTo: view.trailingAnchor,
                constant: -25
            ),

            accountHolderField.heightAnchor.constraint(equalToConstant: 50),
            bankNameField.heightAnchor.constraint(equalToConstant: 50),
            nameField.heightAnchor.constraint(equalToConstant: 50),
            balanceField.heightAnchor.constraint(equalToConstant: 50),
            accountTypeSegmentTitles.heightAnchor.constraint(equalToConstant: 40),
            saveButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }

    // MARK: - Save Account

    @objc func saveButtonTapped() {

        let holderName = accountHolderField.text?
            .trimmingCharacters(in: .whitespacesAndNewlines) ?? ""

        let bankName = bankNameField.text?
            .trimmingCharacters(in: .whitespacesAndNewlines) ?? ""

        let name = nameField.text?
            .trimmingCharacters(in: .whitespacesAndNewlines) ?? ""

        let balanceText = balanceField.text?
            .trimmingCharacters(in: .whitespacesAndNewlines) ?? ""

        // Validate mandatory fields

        if holderName.isEmpty ||
            bankName.isEmpty ||
            name.isEmpty ||
            balanceText.isEmpty {

            showAlert(message: "Please fill all mandatory fields")
            return
        }

        // Validate balance

        guard let balance = Double(balanceText), balance >= 0 else {

            showAlert(message: "Please enter a valid balance")
            return
        }

        // Get selected account type

        guard accountTypeSegmentTitles.selectedSegmentIndex != -1,
              let accountType = accountTypeSegmentTitles.titleForSegment(
                at: accountTypeSegmentTitles.selectedSegmentIndex
              ) else {

            showAlert(message: "Please select an account type")
            return
        }

        // Create new account or update existing account

        let account: Account

        if let existingAccount = accountToEdit {

            account = existingAccount

        } else {

            account = Account(context: context)
            account.id = UUID()
        }

        // Assign values

        account.accountHolderName = holderName
        account.bankName = bankName
        account.name = name
        account.accountType = accountType
        account.balance = balance

        // Save to Core Data

        do {

            try context.save()

            print("ACCOUNT SAVED SUCCESSFULLY")

            navigationController?.popViewController(animated: true)

        } catch {

            print("CORE DATA SAVE ERROR: \(error)")
            print("ERROR DETAILS: \(error.localizedDescription)")

            showAlert(message: error.localizedDescription)
        }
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

    // MARK: - Alert

    func showAlert(message: String) {

        let alert = UIAlertController(
            title: "Account",
            message: message,
            preferredStyle: .alert
        )

        alert.addAction(
            UIAlertAction(title: "OK", style: .default)
        )

        present(alert, animated: true)
    }
}
