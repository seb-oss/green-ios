import SwiftUI

// MARK: - Style

public extension GreenButtonStyle.Configuration {
    struct StatefulStyle {
        private let normal: AnyShapeStyle
        private let pressed: AnyShapeStyle?
        private let disabled: AnyShapeStyle?
        /// Whether the resting `normal` style is the `.surfaceAware` style.
        /// Detected here, before erasure to `AnyShapeStyle` loses the concrete
        /// type, so the view layer can resolve it on iOS 16 (where the
        /// `.surfaceAware` `ShapeStyle` paints nothing — see ``SurfaceAwareBackground``).
        private let isSurfaceAware: Bool

        public init(normal: some ShapeStyle) {
            self.normal = AnyShapeStyle(normal)
            self.pressed = nil
            self.disabled = nil
            self.isSurfaceAware = normal is SurfaceAwareBackground
        }

        public init(
            normal: some ShapeStyle,
            pressed: some ShapeStyle
        ) {
            self.normal = AnyShapeStyle(normal)
            self.pressed = AnyShapeStyle(pressed)
            self.disabled = nil
            self.isSurfaceAware = normal is SurfaceAwareBackground
        }

        public init(
            normal: some ShapeStyle,
            disabled: some ShapeStyle
        ) {
            self.normal = AnyShapeStyle(normal)
            self.pressed = nil
            self.disabled = AnyShapeStyle(disabled)
            self.isSurfaceAware = normal is SurfaceAwareBackground
        }

        public init(
            normal: some ShapeStyle,
            pressed: some ShapeStyle,
            disabled: some ShapeStyle
        ) {
            self.normal = AnyShapeStyle(normal)
            self.pressed = AnyShapeStyle(pressed)
            self.disabled = AnyShapeStyle(disabled)
            self.isSurfaceAware = normal is SurfaceAwareBackground
        }

        public func style(isPressed: Bool, isDisabled: Bool) -> AnyShapeStyle {
            if isDisabled, let disabled { return disabled }
            if isPressed, let pressed { return pressed }
            return normal
        }

        /// Whether the style resolved for the given state is the surface-aware
        /// one — only the resting `normal` slot (enabled, not pressed) can be.
        func isSurfaceAware(isPressed: Bool, isDisabled: Bool) -> Bool {
            isSurfaceAware && !isPressed && !isDisabled
        }
    }

}
