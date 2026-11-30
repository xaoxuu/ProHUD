//
//  ToastButton.swift
//  
//
//  Created by xaoxuu on 2022/9/9.
//

import UIKit

public class ToastButton: Button {
    
    override var customEdgeInset: NSDirectionalEdgeInsets {
        .init(top: 10, leading: 24, bottom: 10, trailing: 24)
    }
    
    public override func update(config: CommonConfiguration, action: Action) {
        titleLabel?.font = .boldSystemFont(ofSize: 15)
        layer.cornerRadiusWithContinuous = 8
        super.update(config: config, action: action)
    }
    
}

