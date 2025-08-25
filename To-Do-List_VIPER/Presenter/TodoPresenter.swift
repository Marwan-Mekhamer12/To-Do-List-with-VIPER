//
//  TodoPresenter.swift
//  To-Do-List_VIPER
//
//  Created by Marwan Mekhamer on 24/08/2025.
//

import Foundation
import Combine

protocol TodoPresenterProtocol {
    var TodoPuplisher: AnyPublisher<[TodoItems], Never> {get}
    func addTodo(title: String)
    func istoggle(id: UUID)
}

final class TodoPresenter: TodoPresenterProtocol {
    
    private let interactor: TodoInteractorProtocol
    
    init(interactor: TodoInteractorProtocol) {
        self.interactor = interactor
    }
    
    var TodoPuplisher: AnyPublisher<[TodoItems], Never> {
        interactor.TodoPuplisher.eraseToAnyPublisher()
    }
    
    func addTodo(title: String) {
        interactor.addTodo(title: title)
    }
    
    func istoggle(id: UUID) {
        interactor.toggleDone(id: id)
    }
    
    
    
}
