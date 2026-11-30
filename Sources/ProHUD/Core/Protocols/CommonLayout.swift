//
//  CommonLayout.swift
//  
//
//  Created by xaoxuu on 2022/9/9.
//

import Foundation

@MainActor
public protocol CommonLayout: BaseController {
    func reloadData()
}

public extension CommonLayout {
    
    func reloadData() {
        guard let self = self as? DefaultLayout else {
            return
        }
        self.reloadData(animated: true)
    }
    
}

extension CommonLayout {
    
}
