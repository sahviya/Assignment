//
//  ProfileViewController.swift
//  Assignment
//
//  Created by Sahviya on 22/12/26.
//


import UIKit

class ProfileViewController: UIViewController,
                             UIImagePickerControllerDelegate,
                             UINavigationControllerDelegate {

    let profileImageView = UIImageView()
    let nameField = UITextField()
    let emailField = UITextField()
    let genderSegment = UISegmentedControl(items: ["Male", "Female", "Other"])
    let saveButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

    func setupUI() {

        view.backgroundColor = .systemGroupedBackground
        title = "My Profile"

        // Profile Image
        profileImageView.image = UIImage(systemName: "person.crop.circle.fill")
        profileImageView.tintColor = .systemBlue
        profileImageView.contentMode = .scaleAspectFill
        profileImageView.clipsToBounds = true
        profileImageView.layer.cornerRadius = 55
        profileImageView.isUserInteractionEnabled = true

        let tapGesture = UITapGestureRecognizer(
            target: self,
            action: #selector(selectProfileImage)
        )
        profileImageView.addGestureRecognizer(tapGesture)

        // Name
        nameField.placeholder = "Enter your full name"
        nameField.borderStyle = .roundedRect

        // Email
        emailField.placeholder = "Enter your email"
        emailField.borderStyle = .roundedRect
        emailField.keyboardType = .emailAddress
        emailField.autocapitalizationType = .none

        // Gender
        genderSegment.selectedSegmentIndex = 0

        // Save Button
        saveButton.setTitle("Save Profile", for: .normal)
        saveButton.backgroundColor = .systemBlue
        saveButton.setTitleColor(.white, for: .normal)
        saveButton.layer.cornerRadius = 12
        saveButton.addTarget(
            self,
            action: #selector(saveProfile),
            for: .touchUpInside
        )

        let stack = UIStackView(arrangedSubviews: [
            profileImageView,
            nameField,
            emailField,
            genderSegment,
            saveButton
        ])

        stack.axis = .vertical
        stack.spacing = 25
        stack.alignment = .fill
        stack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stack)

        profileImageView.translatesAutoresizingMaskIntoConstraints = false
        saveButton.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([

            stack.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor,
                constant: 40
            ),

            stack.leadingAnchor.constraint(
                equalTo: view.leadingAnchor,
                constant: 25
            ),

            stack.trailingAnchor.constraint(
                equalTo: view.trailingAnchor,
                constant: -25
            ),

            profileImageView.heightAnchor.constraint(equalToConstant: 110),
            profileImageView.widthAnchor.constraint(equalToConstant: 110),

            saveButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }

    @objc func selectProfileImage() {

        let picker = UIImagePickerController()
        picker.delegate = self
        picker.sourceType = .photoLibrary

        present(picker, animated: true)
    }

    func imagePickerController(
        _ picker: UIImagePickerController,
        didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]
    ) {

        if let image = info[.originalImage] as? UIImage {
            profileImageView.image = image
        }

        dismiss(animated: true)
    }

    @objc func saveProfile() {

        let name = nameField.text ?? ""
        let email = emailField.text ?? ""

        if name.isEmpty || email.isEmpty {
            showAlert(message: "Please fill all fields")
            return
        }

        showAlert(message: "Profile saved successfully!")
    }

    func showAlert(message: String) {

        let alert = UIAlertController(
            title: "Profile",
            message: message,
            preferredStyle: .alert
        )

        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

