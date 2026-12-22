//
//  ViewController.swift
//  Assignment
//
//  Created by Sahviya on 22/12/26.
//


import UIKit //userInterface
import CoreData

class ViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {

    let welcomeLabel = UILabel()
    let totalBalanceLabel = UILabel()
    let balanceCard = UIView()
    let titleLabel = UILabel()
    let addButton = UIButton(type: .system)
    let tableView = UITableView()
    let backgroundImageView = UIImageView()

    // This array stores all the accounts fetched from Core Data
    var accounts: [Account] = []

    // Getting the Core Data context so that we can access saved account details
    let context = (UIApplication.shared.delegate as! AppDelegate)
        .persistentContainer.viewContext

    override func viewDidLoad() {
        super.viewDidLoad()

        // Setting up all the components of our home screen
        setupUI()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)

        // Whenever we come back to this screen, we fetch the latest account details
        fetchAccounts()
    }

    
func fetchAccounts() {

        // Creating a request to get all the accounts stored in Core Data
        let request = NSFetchRequest<Account>(entityName: "Account")

        do {

            // Fetching the accounts and storing them in our array
            accounts = try context.fetch(request)

            // Updating the total balance whenever accounts are fetched
            updateTotalBalance()

            print("Total accounts: \(accounts.count)")

            // Refreshing the table view to display the latest accounts
            tableView.reloadData()

        } catch {

            print("Error fetching accounts: \(error)")
        }
    }

    // Table View Data Source

    // This tells the table view how many rows it needs to display
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {

        return accounts.count
    }

    // This method decides what information should appear in each row
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(
            withIdentifier: "AccountCell"
        ) ?? UITableViewCell(
            style: .subtitle,
            reuseIdentifier: "AccountCell"
        )

        // Getting the account details for the current row
        let account = accounts[indexPath.row]

        // Displaying the bank name and account details
        cell.textLabel?.text = account.name

        cell.detailTextLabel?.text = "\(account.bankName ?? "") | \(account.accountType ?? "") | ₹\(account.balance)"

        // Adding an icon based on account type
        if account.accountType == "Savings" {
            cell.imageView?.image = UIImage(systemName: "building.columns.fill")
        } else {
            cell.imageView?.image = UIImage(systemName: "briefcase.fill")
        }

        cell.imageView?.tintColor = .systemBlue
        cell.accessoryType = .disclosureIndicator

        return cell
    }

    // MARK: - Account Selection

    // This method gets called when the user taps on an account
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {

        // Getting the account selected by the user
        let selectedAccount = accounts[indexPath.row]

        // Opening the account details screen
        let detailsVC = AccountDetailsViewController()

        // Passing the selected account details to the next screen
        detailsVC.account = selectedAccount

        navigationController?.pushViewController(detailsVC, animated: true)

        // Removing the selection highlight after tapping
        tableView.deselectRow(at: indexPath, animated: true)
    }

    // Setup UI

    func setupUI() {
        
        //used to create and configure the dashboard interface
        

        view.backgroundColor = UIColor.systemGroupedBackground

        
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
        
        // Welcome Heading
        welcomeLabel.text = "Welcome back!"
        welcomeLabel.font = .systemFont(ofSize: 16, weight: .medium)
        welcomeLabel.textColor = .secondaryLabel
        welcomeLabel.translatesAutoresizingMaskIntoConstraints = false

        // Main Heading
        titleLabel.text = "My Finance"
        titleLabel.font = .boldSystemFont(ofSize: 30)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        // Balance Card
        balanceCard.backgroundColor = .systemBlue
        balanceCard.layer.cornerRadius = 20
        balanceCard.translatesAutoresizingMaskIntoConstraints = false

        let balanceHeading = UILabel()
        balanceHeading.text = "Total Balance"
        balanceHeading.textColor = .white
        balanceHeading.font = .systemFont(ofSize: 16)

        totalBalanceLabel.textColor = .white
        totalBalanceLabel.font = .boldSystemFont(ofSize: 30)
        totalBalanceLabel.text = "₹0"

        balanceHeading.translatesAutoresizingMaskIntoConstraints = false
        totalBalanceLabel.translatesAutoresizingMaskIntoConstraints = false

        // Adding both labels inside the balance card
        balanceCard.addSubview(balanceHeading)
        balanceCard.addSubview(totalBalanceLabel)

        // Add Account Button
        addButton.setTitle("+ Add Account", for: .normal)
        addButton.titleLabel?.font = .boldSystemFont(ofSize: 16)
        addButton.backgroundColor = .systemBlue
        addButton.setTitleColor(.white, for: .normal)
        addButton.layer.cornerRadius = 12
        addButton.translatesAutoresizingMaskIntoConstraints = false

        // Table View
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.backgroundColor = .clear
        tableView.rowHeight = 75

//        tableView.register(
//            UITableViewCell.self,
//            forCellReuseIdentifier: "AccountCell"
//        )

        // Adding all the components to the main view
        view.addSubview(welcomeLabel)
        view.addSubview(titleLabel)
        view.addSubview(balanceCard)
        view.addSubview(addButton)
        view.addSubview(tableView)

        // Connecting the table view with its data source and delegate
        tableView.dataSource = self
        tableView.delegate = self

        // Setting the positions and sizes of all components
        NSLayoutConstraint.activate([

            welcomeLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            welcomeLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),

            titleLabel.topAnchor.constraint(equalTo: welcomeLabel.bottomAnchor, constant: 5),
            titleLabel.leadingAnchor.constraint(equalTo: welcomeLabel.leadingAnchor),

            balanceCard.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 25),
            balanceCard.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            balanceCard.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            balanceCard.heightAnchor.constraint(equalToConstant: 130),

            balanceHeading.topAnchor.constraint(equalTo: balanceCard.topAnchor, constant: 25),
            balanceHeading.leadingAnchor.constraint(equalTo: balanceCard.leadingAnchor, constant: 20),

            totalBalanceLabel.topAnchor.constraint(equalTo: balanceHeading.bottomAnchor, constant: 10),
            totalBalanceLabel.leadingAnchor.constraint(equalTo: balanceHeading.leadingAnchor),

            addButton.topAnchor.constraint(equalTo: balanceCard.bottomAnchor, constant: 20),
            addButton.leadingAnchor.constraint(equalTo: balanceCard.leadingAnchor),
            addButton.trailingAnchor.constraint(equalTo: balanceCard.trailingAnchor),
            addButton.heightAnchor.constraint(equalToConstant: 50),

            tableView.topAnchor.constraint(equalTo: addButton.bottomAnchor, constant: 20),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            tableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)

        ])

        // Calling addAccountTapped when the user clicks the Add Account button
        addButton.addTarget(self, action: #selector(addAccountTapped), for: .touchUpInside)
    }

    //Update Total Balance

    func updateTotalBalance() {

        // Adding the balance of all accounts to calculate the total
        let total = accounts.reduce(0) {
            $0 + $1.balance
        }

        // Displaying the calculated amount on the balance card
        totalBalanceLabel.text = "₹\(total)"
    }

    //  Add Account Navigation

    @objc func addAccountTapped() {

        // Opening the screen where the user can create a new account
        let addAccountVC = AddAccountViewController()

        navigationController?.pushViewController(addAccountVC, animated: true)
    }
}
