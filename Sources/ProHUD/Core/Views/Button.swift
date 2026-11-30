//
//  Button.swift
//  
//
//  Created by xaoxuu on 2022/8/29.
//

import UIKit

/// 弹窗的按钮

open class Button: UIButton {
    
    public internal(set) var action: Action?
    
    var customEdgeInset: NSDirectionalEdgeInsets {
        .init(top: 12, leading: 24, bottom: 12, trailing: 24)
    }
    
    @available(iOS, deprecated: 15.0, message: "Use configuration?.contentInsets")
    open override var contentEdgeInsets: UIEdgeInsets {
        get {
            guard let insets = configuration?.contentInsets else { return super.contentEdgeInsets }
            let rtl = effectiveUserInterfaceLayoutDirection == .rightToLeft
            return .init(top: insets.top, left: rtl ? insets.trailing : insets.leading,
                         bottom: insets.bottom, right: rtl ? insets.leading : insets.trailing)
        }
        set {
            guard configuration != nil else {
                super.contentEdgeInsets = newValue
                return
            }
            let rtl = effectiveUserInterfaceLayoutDirection == .rightToLeft
            configuration?.contentInsets = .init(top: newValue.top, leading: rtl ? newValue.right : newValue.left,
                                                 bottom: newValue.bottom, trailing: rtl ? newValue.left : newValue.right)
        }
    }

    public override init(frame: CGRect) {
        super.init(frame: frame)
        var configuration = UIButton.Configuration.plain()
        configuration.background = .clear()
        configuration.contentInsets = customEdgeInset
        configuration.titleTextAttributesTransformer = .init { [weak self] attributes in
            var attributes = attributes
            // Keep titleLabel customizations and state-specific title colors.
            attributes.font = self?.titleLabel?.font
            attributes.foregroundColor = self?.currentTitleColor
            return attributes
        }
        self.configuration = configuration
        addTarget(self, action: #selector(self._onTouchUp(_:)), for: [.touchUpInside, .touchUpOutside])
        addTarget(self, action: #selector(self._onTouchDown(_:)), for: .touchDown)
        addTarget(self, action: #selector(self._onTouchUpInside(_:)), for: .touchUpInside)
    }
    
    required public init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    public convenience init(config: CommonConfiguration, action: Action) {
        self.init(frame: .zero)
        layer.cornerRadiusWithContinuous = 8
        self.update(config: config, action: action)
    }
    
    /// 更新按钮
    /// - Parameter style: 样式
    open func update(config: CommonConfiguration, action: Action) {
        self.action = action
        setTitle(action.title, for: .normal)
        switch action.style {
        case .tinted:
            setTitleColor(config.dynamicBackgroundColor, for: .normal)
            backgroundColor = config.tintColor ?? tintColor ?? .systemBlue
        case .destructive:
            setTitleColor(config.dynamicBackgroundColor, for: .normal)
            backgroundColor = .systemRed
        case .gray:
            setTitleColor(config.secondaryLabelColor, for: .normal)
            backgroundColor = config.secondaryLabelColor.withAlphaComponent(0.08)
        case .filled(let color):
            setTitleColor(config.dynamicBackgroundColor, for: .normal)
            backgroundColor = color
        case .light(let color):
            setTitleColor(color, for: .normal)
            backgroundColor = color.withAlphaComponent(0.15)
        case .plain(let textColor):
            setTitleColor(textColor, for: .normal)
            backgroundColor = .none
            configuration?.contentInsets.top = 0
            configuration?.contentInsets.bottom = 0
        }
        config.customButton?(self)
    }
    
    var onTouchDown: ((_ action: Button) -> Void)?
    public func onTouchDown(handler: @escaping (_ action: Button) -> Void) {
        onTouchDown = handler
    }
    
    var onTouchUp: ((_ action: Button) -> Void)?
    public func onTouchUp(handler: @escaping (_ action: Button) -> Void) {
        onTouchUp = handler
    }
    
    var onTouchUpInside: ((_ action: Button) -> Void)?
    public func onTouchUpInside(handler: @escaping (_ action: Button) -> Void) {
        onTouchUpInside = handler
    }
    
}

extension Button {
    @objc func _onTouchDown(_ sender: Button) {
        onTouchDown?(sender)
    }
    @objc func _onTouchUp(_ sender: Button) {
        onTouchUp?(sender)
    }
    @objc func _onTouchUpInside(_ sender: Button) {
        onTouchUpInside?(sender)
    }
    open override var isHighlighted: Bool {
        didSet {
            UIView.animate(withDuration: 0.1, delay: 0, options: .allowUserInteraction) {
                if self.isEnabled {
                    self.alpha = self.isHighlighted ? 0.6 : 1
                }
            } completion: { done in
                
            }
        }
    }
    open override var isEnabled: Bool {
        didSet {
            UIView.animate(withDuration: 0.1, delay: 0, options: .allowUserInteraction) {
                self.alpha = self.isEnabled ? 1 : 0.2
            } completion: { done in
                
            }
        }
    }
}
