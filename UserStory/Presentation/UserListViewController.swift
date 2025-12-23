//
//  UserListViewController.swift
//  UserStory
//
//  Created by Julia Morozova on 02.12.2025.
//

import UIKit


class UserListViewController: UIViewController {
    
    
    private var users: [User] = []
    
    private lazy var tableView: UITableView = {
        let tableView = UITableView()
        tableView.register(
            UITableViewCell.self,
            forCellReuseIdentifier: "DefaultCell"
        )
        tableView.dataSource = self
        tableView.delegate = self
        tableView.translatesAutoresizingMaskIntoConstraints = false
        return tableView
    }()
    
    private let autolayoutButton: UIButton = {
           let button = UIButton(type: .system)
           button.setTitle("Open autolayout hw", for: .normal)
           button.backgroundColor = .systemBlue
           button.setTitleColor(.white, for: .normal)
           button.layer.cornerRadius = 10
           button.translatesAutoresizingMaskIntoConstraints = false
           return button
       }()

    override func viewDidLoad() {
        super.viewDidLoad()
        tabBarItem.title = "user"
        
        setup()
        featchData()
        setupAutolayoutButton()
        
    }

    private func setup() {
        view.backgroundColor = .systemBackground
        
        view.addSubview(tableView)
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    private func featchData() {
        DispatchQueue.global().asyncAfter(deadline: .now()) { [self] in
            users = [
                User(name: "Anton Ivanov", job: "iOS Developer", address: "Moscow, Red Square, 1", image: nil),
                User(name: "Maria Petrova", job: "Designer", address: "Saint Petersburg, Nevsky, 10", image: nil),
                User(name: "Ivan Sidorov", job: "QA Engineer", address: "Kazan, Lenin Street, 5", image: nil)
            ]
            
            DispatchQueue.main.async { [self] in
                tableView.reloadData()
            }

        }
        
    }
    
    private func setupAutolayoutButton() {
        view.addSubview(autolayoutButton)
        
        NSLayoutConstraint.activate([
            autolayoutButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            autolayoutButton.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            autolayoutButton.widthAnchor.constraint(equalToConstant: 250),
            autolayoutButton.heightAnchor.constraint(equalToConstant: 50)
        ])
        
        autolayoutButton.addTarget(self, action: #selector(openAutolayout), for: .touchUpInside)
    }
    
    @objc private func openAutolayout() {
            let autolayoutVC = AutolayoutViewController()
            navigationController?.pushViewController(autolayoutVC, animated: true)
            
        }

}

extension UserListViewController: UITableViewDataSource {
    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        users.count
    }
    
    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(
            withIdentifier: "DefaultCell",
            for: indexPath
        )
        let user = users[indexPath.row]
        cell.textLabel?.text = user.name
            
        return cell
    }
}


extension UserListViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let selectedUser = users[indexPath.row]
        
        let userDetailVC = UserDetailViewController(user: selectedUser)
        navigationController?.pushViewController(userDetailVC, animated: true)
        tableView.deselectRow(at: indexPath, animated: true)
    }
}

struct User {
    let name: String
    let job: String
    let address: String
    let image: UIImage?
}
