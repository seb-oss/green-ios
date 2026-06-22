import SwiftUI

/// A toolbar button that dismisses or closes the current view.
///
/// `ToolbarCloseButton` is a `ToolbarContent` that displays a close affordance in the toolbar.
/// On iOS 26+, it uses the system-native close button role with a tinted appearance. On earlier
/// iOS versions, it displays an `xmark.circle.fill` symbol.
///
/// For most use cases, prefer the ``toolbarCloseButton(placement:action:)`` view modifier,
/// which wraps this type and automatically places it in `.topBarTrailing`. Use `ToolbarCloseButton`
/// directly only when you need custom toolbar placement.
///
/// ## Usage
/// ```swift
/// NavigationStack {
///     MyView()
///         .toolbarCloseButton { dismiss() }
/// }
/// ```
///
/// Or with custom placement:
/// ```swift
/// NavigationStack {
///     MyView()
///         .toolbar {
///             ToolbarCloseButton(placement: .topBarLeading) { dismiss() }
///         }
/// }
/// ```
public struct ToolbarCloseButton: ToolbarContent {
    private let placement: ToolbarItemPlacement
    private let action: () -> Void

    /// Creates a close button for the toolbar.
    ///
    /// - Parameters:
    ///   - placement: The toolbar placement where the button appears. Defaults to `.topBarTrailing` via the modifier.
    ///   - action: A closure called when the button is tapped.
    public init(
        placement: ToolbarItemPlacement,
        _ action: @escaping () -> Void
    ) {
        self.placement = placement
        self.action = action
    }

    @available(iOS, deprecated: 17, message: "Call `.surfaceAware directly`")
    private var backgroundStyle: some ShapeStyle {
        if #available(iOS 17, *) {
            return .surfaceAware
        } else {
            return .clear
        }
    }

    public var body: some ToolbarContent {
        ToolbarItem(placement: placement) {
            button
                .accessibilityLabel(
                    String(localized: "GreeniOS.Accessibility.Close", bundle: .module)
                )
        }
    }

    @ViewBuilder private var button: some View {
        if #available(iOS 26, *) {
            Button(role: .close, action: action)
                .tint(.gds(.contentNeutral02))

        } else {
            Button(systemName: "xmark.circle.fill", action: action)
                .foregroundStyle(
                    .gds(.contentNeutral02),
                    backgroundStyle
                )
                .font(.system(size: 24))
        }
        
    }
}

extension View {
    /// Adds a close button to the view's toolbar.
    ///
    /// This modifier places the close button in the toolbar, automatically positioning it at
    /// `.topBarTrailing` unless a different placement is specified. The button adapts based on
    /// the iOS version: native close button role on iOS 26+, custom xmark icon on earlier versions.
    ///
    /// The view must be inside a `NavigationStack` for the button to be visible.
    ///
    /// ```swift
    /// NavigationStack {
    ///     MyView()
    ///         .toolbarCloseButton { dismiss() }
    /// }
    /// ```
    ///
    /// - Parameters:
    ///   - placement: The toolbar placement for the button. Defaults to `.topBarTrailing`.
    ///   - action: A closure called when the button is tapped.
    public func toolbarCloseButton(
        placement: ToolbarItemPlacement = .topBarTrailing,
        action: @escaping () -> Void
    ) -> some View {
        toolbar {
            ToolbarCloseButton(placement: placement, action)
        }
    }
}

@available(iOS 16)
#Preview {
    NavigationStack {
        Text("Hello World")
            .toolbarCloseButton {}
            .navigationTitle("Title")
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .surface(.neutral02)
    }
}
