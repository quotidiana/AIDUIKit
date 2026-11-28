//
//  AIDUIComponent.swift
//  AIDUIKit
//
//  Created by Patricio Reyes on 08/09/23.
//

import Foundation

/// A generic component that can be used to represent any UI component in the AIDUI system.
/// 
/// Components are defined by a name and a set of arguments that conform to the `AIDUIComponentScheme` protocol.
/// This allows for type-safe component creation while maintaining flexibility for different component types.
public struct AIDUIComponent<T: AIDUIComponentScheme>: Codable, Hashable {
    /// The name of the component, used to identify which component builder to use
    public let name: String
    
    /// The arguments/configuration for this component instance
    public let arguments: T
    
    /// Creates a new AIDUIComponent
    /// - Parameters:
    ///   - name: The component name
    ///   - arguments: The component arguments
    public init(name: String, arguments: T) {
        self.name = name
        self.arguments = arguments
    }
}

/// The data a component is built from, and the name it's sent under.
///
/// `name` is the component's wire name (the payload's `"name"`, e.g. `"bar_chart"`).
/// Registering by scheme type keys the factory on it, so the name is declared once,
/// next to the data it describes.
public protocol AIDUIComponentScheme: Codable, Hashable {
    static var name: String { get }
}

/// Empty scheme for components that don't require any arguments. Also used to
/// read a payload's name before its arguments are decoded.
public struct EmptyScheme: AIDUIComponentScheme {
    public static let name = ""
    public init() {}
} 