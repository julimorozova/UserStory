//
//  ViewController.swift
//  UserStory
//
//  Created by Julia Morozova on 12.11.2025.
//

import UIKit

class UserDetailViewController: UIViewController {
    
    var user: User?
    
    private var isFullNameShown: Bool = true
    private var fullName: String?
    
    
    private lazy var imageView: UIImageView = {
        let imageView = UIImageView(frame: CGRect(x: 16, y: 87, width: 358, height: 358))
        imageView.image = UIImage(systemName: "person.fill")
        imageView.contentMode = .scaleToFill
        imageView.backgroundColor = .quaternaryLabel
        imageView.tintColor = .lightGray
        imageView.layer.cornerRadius = 40
        imageView.clipsToBounds = true
        return imageView
    }()
    
    private lazy var cameraButton: UIButton = {
        let button = UIButton(frame: CGRect(x: 294, y: 365, width: 80, height: 80))
        button.setImage(UIImage(systemName: "camera.fill"), for: .normal)
        button.setPreferredSymbolConfiguration(UIImage.SymbolConfiguration(scale: .large), forImageIn: .normal)
        button.backgroundColor = .systemBlue
        button.tintColor = .white
        button.layer.cornerRadius = 40
        button.addTarget(self, action: #selector(didTapCameraButton), for: .touchUpInside)
        return button
    }()
    
    private lazy var nameLabel: UILabel = {
        let label = UILabel(frame: CGRect(x: 16, y: 453, width: 358, height: 40))
        label.font = UIFont.systemFont(ofSize: 30, weight: .bold)
        return label
    }()
    
    private lazy var descriptionLabel: UILabel = {
        let label = UILabel(frame: CGRect(x: 16, y: 501, width: 358, height: 21))
        return label
    }()
    
    private lazy var toggleNameButton: UIButton = {
        let button = UIButton(frame: CGRect(x: 330, y: 453, width: 40, height: 40))
        button.setImage(UIImage(systemName: "arrow.left.arrow.right"), for: .normal)
        button.addTarget(self, action: #selector(didTapToggleNameButton), for: .touchUpInside)
        return button
    }()
    
    private lazy var addressLabel: UILabel = {
        let label = UILabel(frame: CGRect(x: 16, y: 530, width: 300, height: 21))
        label.font = UIFont.systemFont(ofSize: 15)
        label.textColor = .secondaryLabel
        return label
    }()
    
    private lazy var copyAddressButton: UIButton = {
        let button = UIButton(frame: CGRect(x: 330, y: 525, width: 40, height: 30))
        button.setImage(UIImage(systemName: "doc.on.doc"), for: .normal)
        button.tintColor = .systemBlue
        button.addTarget(self, action: #selector(didTapCopyAddressButton), for: .touchUpInside)
        return button
    }()
    
    private lazy var editButton: UIButton = {
        let button = UIButton(frame: CGRect(x: 16, y: 760, width: 358, height: 50))
        button.setTitle("Edit", for: .normal)
        button.setTitleColor(.black, for: .normal)
        button.layer.cornerRadius = 10
        button.layer.borderWidth = 1
        button.layer.borderColor = UIColor.black.cgColor
        button.addTarget(self, action: #selector(didTapEditButton), for: .touchUpInside)
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
        
        if let user = user {
            fullName = user.name
            nameLabel.text = user.name
            descriptionLabel.text = user.job
            addressLabel.text = user.address
            if let image = user.image {
                imageView.image = image
            }
        }
        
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
        
    }
    
    private func setupViewModel(_ model: ViewModel) {
        nameLabel.text = model.name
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
            nameLabel.text = fullName
        
        } else {
            let firstName = fullName?.components(separatedBy: " ").first ?? fullName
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
