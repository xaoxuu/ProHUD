//
//  SheetButton.swift
//  
//
//  Created by xaoxuu on 2022/9/9.
//

import UIKit

public class SheetButton: Button {
    
    override var customEdgeInset: NSDirectionalEdgeInsets {
        .init(top: 14, leading: 28, bottom: 14, trailing: 28)
    }
    
    public override func update(config: CommonConfiguration, action: Action) {
        titleLabel?.font = .boldSystemFont(ofSize: 18)
        layer.cornerRadiusWithContinuous = 12
        super.update(config: config, action: action)
    }
    
}
