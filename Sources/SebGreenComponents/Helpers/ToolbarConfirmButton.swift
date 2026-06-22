import GdsColours
import SwiftUI

/// A toolbar button that confirms or completes an action.
///
/// `ToolbarConfirmButton` is a `ToolbarContent` that displays a confirmation affordance in the toolbar,
/// using the system-native confirm button role with a checkmark icon. It's available on iOS 26+ only.
///
/// For most use cases, prefer the ``toolbarConfirmButton(action:)`` view modifier, which wraps
/// this type and automatically places it in `.confirmationAction`. Use `ToolbarConfirmButton` directly
/// only when you need custom behavior.
///
/// ## Usage
/// ```swift
/// NavigationStack {
///     MyView()
///         .toolbarConfirmButton { confirmAction() }
/// }
/// ```
///
/// - Requires: iOS 26 or later
@available(iOS 26, *)
public struct ToolbarConfirmButton: ToolbarContent {
    private let action: () -> Void

    /// Creates a confirm button for the toolbar.
    ///
    /// - Parameter action: A closure called when the button is tapped.
    public init(_ action: @escaping () -> Void) {
        self.action = action
    }

    public var body: some ToolbarContent {
        ToolbarItem(placement: .confirmationAction) {
            Button(role: .confirm, action: action) {
                Image(systemName: "checkmark")
                    .foregroundStyle(.gds(.contentNeutral03))
            }
            .buttonStyle(.glassProminent)
            .tint(.gds(.l3Neutral03))
            .accessibilityLabel(
                String(localized: "GreeniOS.Accessibility.Confirm", bundle: .module)
            )
        }
    }
}

@available(iOS 26, *)
extension View {
    /// Adds a confirm button to the view's toolbar.
    ///
    /// This modifier automatically places the button in the `.confirmationAction` position.
    /// The view must be inside a `NavigationStack` or similar navigation context for the
    /// button to be visible.
    ///
    /// ```swift
    /// NavigationStack {
    ///     MyView()
    ///         .toolbarConfirmButton { saveChanges() }
    /// }
    /// ```
    ///
    /// - Parameter action: A closure called when the button is tapped.
    /// - Requires: iOS 26 or later
    public func toolbarConfirmButton(action: @escaping () -> Void) -> some View {
        toolbar {
            ToolbarConfirmButton(action)
        }
    }
}


@available(iOS 26, *)
#Preview {
    NavigationStack {
        Text("Hello World")
            .toolbarConfirmButton {}
    }
}
