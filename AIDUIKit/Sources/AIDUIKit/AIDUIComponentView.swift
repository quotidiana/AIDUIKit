//
//  AIDUIComponentView.swift
//  AIDUIKit
//
//  Created by Patricio Reyes on 11/30/24.
//

import SwiftUI

/// Protocol for SwiftUI views that can be used as AIDUI components
/// 
/// Conforming views must be initializable with a scheme that defines their configuration.
/// This protocol enables type-safe component creation while maintaining flexibility.
public protocol AIDUIComponentView<Scheme>: View {
    /// The scheme type that configures this component
    associatedtype Scheme: AIDUIComponentScheme
    
    /// Creates a new instance of the component with the given scheme
    /// - Parameter scheme: The configuration scheme for this component
    init(scheme: Scheme)
}

// MARK: - Convenience Extensions

public extension AIDUIComponentView {
    /// Creates a component builder function for use with AIDUIComponentFactory
    /// - Returns: A component builder function
    static func builder() -> AIDUIComponentFactory.ComponentBuilder {
        return { data in
            do {
                let decoder = JSONDecoder()
                decoder.keyDecodingStrategy = .convertFromSnakeCase
                
                let component = try decoder.decode(AIDUIComponent<Scheme>.self, from: data)
                return AnyView(Self(scheme: component.arguments))
            } catch {
                print("❌ Error decoding \(String(describing: Self.self)): \(error)")
                return AnyView(EmptyView())
            }
        }
    }
}

// MARK: - Registration Helper

public extension AIDUIComponentFactory {
    /// Registers a component view under its scheme's name.
    ///
    ///     factory.register(BarChartView.self)
    func register<T: AIDUIComponentView>(_ componentType: T.Type) {
        register(T.Scheme.self) { T(scheme: $0) }
    }

    /// Registers a scheme under its name with a view built from it, for when the
    /// app wraps or styles the component.
    ///
    ///     factory.register(BarChartScheme.self) { BarChartView(scheme: $0).padding() }
    func register<S: AIDUIComponentScheme, V: View>(
        _ schemeType: S.Type,
        @ViewBuilder view: @escaping (S) -> V
    ) {
        register(component: S.name) { data in
            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
            let component = try decoder.decode(AIDUIComponent<S>.self, from: data)
            return AnyView(view(component.arguments))
        }
    }
}
