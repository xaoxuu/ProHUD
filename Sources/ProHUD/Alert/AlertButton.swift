//
//  AlertButton.swift
//  
//
//  Created by xaoxuu on 2023/4/27.
//

import UIKit

public class AlertButton: Button {
    
    override var customEdgeInset: NSDirectionalEdgeInsets {
        .init(top: 12, leading: 24, bottom: 12, trailing: 24)
    }
    
    public override func update(config: CommonConfiguration, action: Action) {
        titleLabel?.font = .boldSystemFont(ofSize: 15)
        layer.cornerRadiusWithContinuous = 8
        super.update(config: config, action: action)
    }
    
}


