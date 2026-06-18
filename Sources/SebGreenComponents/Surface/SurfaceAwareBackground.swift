import SwiftUI

/// A `ShapeStyle` that resolves the background color
/// based on the parent's `Level` and `Surface` from the environment.
///
/// - Important: This style resolves its color through `ShapeStyle.resolve(in:)`,
///   which SwiftUI only invokes on **iOS 17+**. On iOS 16 the style paints
///   nothing, so prefer ``SwiftUICore/View/surfaceAwareBackground(in:)`` (which
///   resolves the same color in the view layer) for view backgrounds that must
///   support iOS 16.
public struct SurfaceAwareBackground: ShapeStyle {
    public func resolve(in environment: EnvironmentValues) -> some ShapeStyle {
        let level = environment.level.above
        let surface = environment.surface
        return surface.color(for: level)
    }
}

extension ShapeStyle where Self == SurfaceAwareBackground {
    /// A background style that automatically resolves the correct color
    /// based on the parent view's `Level` and `Surface` environment values.
    public static var surfaceAware: SurfaceAwareBackground {
        SurfaceAwareBackground()
    }
}

extension View {
    /// Fills the view's background with the level-aware "surface above" color —
    /// the same color as the ``SurfaceAwareBackground`` (`.surfaceAware`) style,
    /// but resolved in the view layer so it works on **iOS 16 too**.
    ///
    /// `.surfaceAware` is a `ShapeStyle` whose color is produced by
    /// `resolve(in:)`, which SwiftUI only calls on iOS 17+. Reading the
    /// `Level`/`Surface` environment here and painting a concrete `Color`
    /// sidesteps that limitation.
    func surfaceAwareBackground(in shape: some Shape = Rectangle()) -> some View {
        modifier(SurfaceAwareBackgroundModifier(shape: shape))
    }

    /// Applies a shape background that may be surface-aware. When `surfaceAware`
    /// is `true` the color is resolved in the view layer via
    /// ``surfaceAwareBackground(in:)`` (so it paints on iOS 16, where the
    /// `.surfaceAware` `ShapeStyle` would not); otherwise `style` is applied
    /// directly. Both branches use the same `shape`, so corner style is
    /// identical regardless of the path. Lets type-erased call sites
    /// (`AnyShapeStyle`) keep iOS 16 support by carrying a detected flag rather
    /// than the lost concrete type.
    @ViewBuilder
    func resolvedBackground(
        _ style: AnyShapeStyle,
        surfaceAware: Bool,
        in shape: some Shape
    ) -> some View {
        if surfaceAware {
            surfaceAwareBackground(in: shape)
        } else {
            background(style, in: shape)
        }
    }
}

/// Resolves the `Level`/`Surface` environment in the view layer (rather than via
/// the iOS 17-only `ShapeStyle.resolve(in:)`) and paints a concrete `Color`.
private struct SurfaceAwareBackgroundModifier<S: Shape>: ViewModifier {
    @Environment(\.level) private var level
    @Environment(\.surface) private var surface
    let shape: S

    func body(content: Content) -> some View {
        content.background(surface.color(for: level.above), in: shape)
    }
}
