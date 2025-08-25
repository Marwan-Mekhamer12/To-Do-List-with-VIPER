//
//  TodoInteractor.swift
//  To-Do-List_VIPER
//
//  Created by Marwan Mekhamer on 24/08/2025.
//

// Business Logic: -

import Foundation
import Combine

protocol TodoInteractorProtocol {
    var TodoPuplisher: CurrentValueSubject<[TodoItems], Never> {get}
    func addTodo(title: String)
    func toggleDone(id: UUID)
}

final class TodoInteractor: TodoInteractorProtocol {
    
    var TodoPuplisher = CurrentValueSubject<[TodoItems], Never>([]) // arrData = have data
    
    func addTodo(title: String) {
        var items = TodoPuplisher.value
        let item = TodoItems(id: UUID(), title: title, toggle: false)
        items.append(item)
        TodoPuplisher.send(items)
    }
    
    func toggleDone(id: UUID) {
        var items = TodoPuplisher.value
        if let index = items.firstIndex(where: { $0.id == id }) {
            let item = items[index]
            items[index] = TodoItems(id: item.id, title: item.title, toggle: !item.toggle)
            TodoPuplisher.send(items)
        }
    }
    
    
}
