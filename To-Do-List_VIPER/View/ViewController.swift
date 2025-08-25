//
//  ViewController.swift
//  To-Do-List_VIPER
//
//  Created by Marwan Mekhamer on 24/08/2025.
//

import UIKit
import Combine

class ViewController: UIViewController {

    @IBOutlet weak var tableView: UITableView!
    
    var arrData = [TodoItems]()
    var cancelLabel = Set<AnyCancellable>()
    private let presenter: TodoPresenterProtocol
    init(presenter: TodoPresenterProtocol) {
        self.presenter = presenter
        super.init(nibName: nil, bundle: nil)
        
    }
    
    required init?(coder: NSCoder) {
        let interactor = TodoInteractor()
        let presenter = TodoPresenter(interactor: interactor)
        self.presenter = presenter
        super.init(coder: coder)
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        tableView.delegate = self
        tableView.dataSource = self
        title = "To-Do-List"
        barButtonItem()
        BindingUpdate()
        
    }
    
    func BindingUpdate() {
        presenter.TodoPuplisher
            .receive(on: DispatchQueue.main)
            .sink { [weak self] items in
                self?.arrData = items
                self?.tableView.reloadData()
            }
            .store(in: &cancelLabel)
    }
    
    func barButtonItem() {
        let bar = UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(addTitles))
        navigationItem.rightBarButtonItem = bar
    }

    @objc
    func addTitles() {
        let alert = UIAlertController(title: "What do you thinging about?", message: "You can add any notes", preferredStyle: .alert)
        alert.addTextField { text in
            text.placeholder = "Add notes"
        }
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Save", style: .default, handler: { [weak self] _ in
            if let text = alert.textFields?.first?.text, !text.isEmpty {
                self?.presenter.addTodo(title: text)
            }
        }))
        present(alert, animated: true)
    }

}


extension ViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return arrData.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let items = arrData[indexPath.row]
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        cell.textLabel?.text = items.title
        cell.accessoryType = items.toggle ? .checkmark : .none
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let item = arrData[indexPath.row]
        presenter.istoggle(id: item.id)
        print(item.id)
    }
}
