import SwiftUI

struct CalloutAppearance {
    struct Background {
        let color: AnyShapeStyle
        let isSurfaceAware: Bool
        
        private init(color: AnyShapeStyle, isSurfaceAware: Bool) {
            self.color = color
            self.isSurfaceAware = isSurfaceAware
        }
        
        static func background(_ color: AnyShapeStyle, isSurfaceAware: Bool = false) -> Self {
            Self(color: color, isSurfaceAware: false)
        }
    }
    
    let background: Background
    var borderColor: Color = .clear
    var iconColor: Color = .white
    var textColor: Color = .white
    let severityIcon: Icon?
    var primaryActionStyle: GreenButtonStyle = .tonal(
        dimensions: .small,
        iconPosition: .trailing
    )
    var closeButtonColors: (Surface) -> CloseButtonColors = { _ in
        .init(
            primary: .gds(.contentNeutral05),
            secondary: .gds(.l3Tonal01, bundle: .module)
        )
    }

    struct Icon {
        let iconSystemName: String
        let accessibilitySeverityLabel: String
    }

    struct CloseButtonColors {
        let primary: Color
        let secondary: Color
    }
}
