//
//  TodoRouter.swift
//  To-Do-List_VIPER
//
//  Created by Marwan Mekhamer on 24/08/2025.
//

import UIKit

protocol TodoRouterProtocol {
    static func createModule() -> UIViewController
}

final class TodoRouter: TodoRouterProtocol {
    
    
    static func createModule() -> UIViewController {
        let interactor = TodoInteractor()
        let presenter = TodoPresenter(interactor: interactor)
        let view = ViewController(presenter: presenter)
        return view
    }
    
    
    
}
