//
//  AutolayoutViewController.swift
//  UserStory
//
//  Created by Julia Morozova on 23.12.2025.
//

import UIKit

class AutolayoutViewController: UIViewController {
    
    private let label1: UILabel = {
           let label = UILabel()
           label.text = "Наше дело не так однозначно, как может показаться: перспективное планирование однозначно определяет каждого участника как способного принимать собственные решения касаемо кластеризации усилий."
           label.numberOfLines = 0
           label.backgroundColor = .systemBlue.withAlphaComponent(0.3)
           label.textAlignment = .center
           label.translatesAutoresizingMaskIntoConstraints = false
           return label
       }()
       
       private let label2: UILabel = {
           let label = UILabel()
           label.text = "Короткий текст"
           label.numberOfLines = 0
           label.backgroundColor = .systemGreen.withAlphaComponent(0.3)
           label.textAlignment = .center
           label.translatesAutoresizingMaskIntoConstraints = false
           return label
       }()
       
       private let imageView: UIImageView = {
           let iv = UIImageView()
           iv.backgroundColor = .systemRed.withAlphaComponent(0.3)
           iv.contentMode = .scaleAspectFit
           iv.image = UIImage(systemName: "star.fill")
           iv.tintColor = .systemYellow
           iv.translatesAutoresizingMaskIntoConstraints = false
           return iv
       }()
       
       private var portraitConstraints: [NSLayoutConstraint] = []
       private var landscapeConstraints: [NSLayoutConstraint] = []
       
       override func viewDidLoad() {
           super.viewDidLoad()
           setupViews()
           setupPriorities()
           setupConstraints()
           updateConstraintsForOrientation()
       }
       
       private func setupViews() {
           view.backgroundColor = .systemBackground
           title = "Autolayput homework"
           
           view.addSubview(label1)
           view.addSubview(label2)
           view.addSubview(imageView)
       }
       
       private func setupPriorities() {
           label1.setContentHuggingPriority(.defaultLow, for: .horizontal)
           label2.setContentHuggingPriority(.defaultHigh, for: .horizontal)
           
           label1.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
           label2.setContentCompressionResistancePriority(.defaultHigh, for: .horizontal)
       }
       
       private func setupConstraints() {
           portraitConstraints = [
               label1.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
               label1.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
               
               label2.leadingAnchor.constraint(equalTo: label1.trailingAnchor, constant: 20),
               label2.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
               label2.topAnchor.constraint(equalTo: label1.topAnchor),
               label2.widthAnchor.constraint(equalTo: label1.widthAnchor),
               
               imageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
               imageView.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -50),
               imageView.widthAnchor.constraint(equalToConstant: 100),
               imageView.heightAnchor.constraint(equalToConstant: 100),
               
               imageView.topAnchor.constraint(greaterThanOrEqualTo: label1.bottomAnchor, constant: 10),
               imageView.topAnchor.constraint(greaterThanOrEqualTo: label2.bottomAnchor, constant: 10)
           ]
           
           landscapeConstraints = [
               label1.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
               label1.centerYAnchor.constraint(equalTo: view.centerYAnchor),
               
               imageView.leadingAnchor.constraint(equalTo: label1.trailingAnchor, constant: 20),
               imageView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
               imageView.widthAnchor.constraint(equalToConstant: 100),
               imageView.heightAnchor.constraint(equalToConstant: 100),
               
               label2.leadingAnchor.constraint(equalTo: imageView.trailingAnchor, constant: 20),
               label2.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
               label2.centerYAnchor.constraint(equalTo: view.centerYAnchor),
               label2.widthAnchor.constraint(equalToConstant: 100),
               
           ]
       }
       
       private func updateConstraintsForOrientation() {
           if UIDevice.current.orientation.isLandscape {
               NSLayoutConstraint.deactivate(portraitConstraints)
               NSLayoutConstraint.activate(landscapeConstraints)
           } else {
               NSLayoutConstraint.deactivate(landscapeConstraints)
               NSLayoutConstraint.activate(portraitConstraints)
           }
       }
       
    override func viewWillTransition(to size: CGSize, with coordinator: UIViewControllerTransitionCoordinator) {
        super.viewWillTransition(to: size, with: coordinator)
        
        coordinator.animate(alongsideTransition: { _ in
            self.updateConstraintsForOrientation()
        })
    }

   

}
