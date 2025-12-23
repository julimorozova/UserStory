//
//  ViewController.swift
//  UserStory
//
//  Created by Julia Morozova on 12.11.2025.
//

import UIKit

class UserDetailViewController: UIViewController {
    
    private let user: User
    private var isFullNameShown: Bool = true
    
    private var imageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(systemName: "person.fill")
        imageView.contentMode = .scaleAspectFill
        imageView.backgroundColor = .quaternaryLabel
        imageView.tintColor = .lightGray
        imageView.layer.cornerRadius = 40
        imageView.clipsToBounds = true
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private var cameraButton: UIButton = {
        let button = UIButton()
        button.setImage(UIImage(systemName: "camera.fill"), for: .normal)
        button.setPreferredSymbolConfiguration(UIImage.SymbolConfiguration(scale: .large), forImageIn: .normal)
        button.backgroundColor = .systemBlue
        button.tintColor = .white
        button.layer.cornerRadius = 40
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private var nameLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 30, weight: .bold)
        label.translatesAutoresizingMaskIntoConstraints = false
        label.setContentCompressionResistancePriority(.required, for: .horizontal)
        return label
    }()
    
    private var descriptionLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 17)
        label.textColor = .label
        label.translatesAutoresizingMaskIntoConstraints = false
        label.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        return label
    }()
    
    private var toggleNameButton: UIButton = {
        let button = UIButton()
        button.setImage(UIImage(systemName: "arrow.left.arrow.right"), for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private var addressLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 15)
        label.textColor = .secondaryLabel
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private var copyAddressButton: UIButton = {
        let button = UIButton()
        button.setImage(UIImage(systemName: "doc.on.doc"), for: .normal)
        button.tintColor = .systemBlue
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private var editButton: UIButton = {
        let button = UIButton()
        button.setTitle("Edit", for: .normal)
        button.setTitleColor(.black, for: .normal)
        button.layer.cornerRadius = 10
        button.layer.borderWidth = 1
        button.layer.borderColor = UIColor.black.cgColor
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    
    init(user: User) {
            self.user = user
            super.init(nibName: nil, bundle: nil)
    }
    
    @available(*, unavailable, message: "Use init(user:) instead")
      required init?(coder: NSCoder) {
          fatalError("init(coder:) has not been implemented")
      }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
        setupConstraints()
        configure()
        
    }

    private func setup() {
        view.backgroundColor = .systemBackground
        
        view.addSubview(imageView)
        view.addSubview(cameraButton)
        view.addSubview(nameLabel)
        view.addSubview(descriptionLabel)
        view.addSubview(toggleNameButton)
        view.addSubview(addressLabel)
        view.addSubview(copyAddressButton)
        view.addSubview(editButton)
        
        cameraButton.addTarget(self, action: #selector(didTapCameraButton), for: .touchUpInside)
        toggleNameButton.addTarget(self, action: #selector(didTapToggleNameButton), for: .touchUpInside)
        copyAddressButton.addTarget(self, action: #selector(didTapCopyAddressButton), for: .touchUpInside)
        editButton.addTarget(self, action: #selector(didTapEditButton), for: .touchUpInside)
        
    }
    
    private func setupConstraints() {
            NSLayoutConstraint.activate([
                
                imageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
                imageView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
                imageView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
                imageView.heightAnchor.constraint(equalTo: imageView.widthAnchor),
                
                cameraButton.trailingAnchor.constraint(equalTo: imageView.trailingAnchor),
                cameraButton.bottomAnchor.constraint(equalTo: imageView.bottomAnchor),
                cameraButton.widthAnchor.constraint(equalToConstant: 80),
                cameraButton.heightAnchor.constraint(equalToConstant: 80),
                
                nameLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 20),
                nameLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
                nameLabel.trailingAnchor.constraint(equalTo: toggleNameButton.leadingAnchor, constant: -8),
                
                toggleNameButton.centerYAnchor.constraint(equalTo: nameLabel.centerYAnchor),
                toggleNameButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
                toggleNameButton.widthAnchor.constraint(equalToConstant: 40),
                toggleNameButton.heightAnchor.constraint(equalToConstant: 40),
                
                descriptionLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 8),
                descriptionLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
                descriptionLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
                
                addressLabel.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 8),
                addressLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
                addressLabel.trailingAnchor.constraint(equalTo: copyAddressButton.leadingAnchor, constant: -8),
                
                copyAddressButton.centerYAnchor.constraint(equalTo: addressLabel.centerYAnchor),
                copyAddressButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
                copyAddressButton.widthAnchor.constraint(equalToConstant: 40),
                copyAddressButton.heightAnchor.constraint(equalToConstant: 30),
               
                editButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
                editButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
                editButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
                editButton.heightAnchor.constraint(equalToConstant: 50)
            ])
        }
    
    private func configure() {
        nameLabel.text = user.name
        descriptionLabel.text = user.job
        addressLabel.text = user.address
        
        if let image = user.image {
            imageView.image = image
        }
    }
    
    private func selectImageAction(
        sourceType: UIImagePickerController.SourceType
    ) {
        if UIImagePickerController.isSourceTypeAvailable(sourceType) {
            let pickerController = UIImagePickerController()
            pickerController.delegate = self
            pickerController.sourceType = sourceType
            pickerController.allowsEditing = true
            present(pickerController, animated: true)
        }
    }
    
    @objc private func didTapCameraButton(_ sender: UIButton) {
        let alertController = UIAlertController(title: "Choose a image of profile", message: nil, preferredStyle: .actionSheet)
        
        let firstAction = UIAlertAction(title: "Choose from Gallery", style: .default) {
            [self] _ in selectImageAction(sourceType: .photoLibrary)
        }
        let secondAction = UIAlertAction(title: "Take Photo", style: .default) {
            [self] _ in selectImageAction(sourceType: .camera)
        }
        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel)
        
        alertController.addAction(firstAction)
        alertController.addAction(secondAction)
        alertController.addAction(cancelAction)
        
        present(alertController, animated: true)
    }
    
    @objc private func didTapToggleNameButton() {
        isFullNameShown.toggle()
        
        if isFullNameShown {
            nameLabel.text = user.name
        
        } else {
            let firstName = user.name.components(separatedBy: " ").first ?? user.name
            nameLabel.text = firstName
           
        }
    }
    
    @objc private func didTapCopyAddressButton() {
            guard let address = addressLabel.text, !address.isEmpty else {
                return
            }
            
            UIPasteboard.general.string = address
            showCopiedConfirmation()
        }
        
    private func showCopiedConfirmation() {
        copyAddressButton.setImage(UIImage(systemName: "checkmark"), for: .normal)
        copyAddressButton.tintColor = .systemGreen
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { [weak self] in
            self?.copyAddressButton.setImage(UIImage(systemName: "doc.on.doc"), for: .normal)
            self?.copyAddressButton.tintColor = .systemBlue
        }
    }
    @objc private func didTapEditButton() {
           let alert = UIAlertController(
               title: "Edit Profile",
               message: "Soon",
               preferredStyle: .alert
           )
           alert.addAction(UIAlertAction(title: "OK", style: .default))
           present(alert, animated: true)
       }


}

extension UserDetailViewController {
    struct ViewModel {
        let name: String
    }
}

extension UserDetailViewController: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    
    func imagePickerController(
        _ picker: UIImagePickerController,
        didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]
    ) {
        let selectedImage = info[.editedImage] as? UIImage
        imageView.image = selectedImage
        dismiss(animated: true)
    }
}
