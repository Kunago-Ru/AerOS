import QtQuick

// Stub replacement: the original MaterialShape was a ShapeCanvas backed by the
// qs.modules.common.widgets.shapes JS library (material-shapes.js, offset.js,
// corner-rounding.js, rounded-polygon.js), which no longer exists and has no
// backup. This Rectangle-based stand-in exposes the same public API the rest
// of the theme relies on: shape (same enum), implicitSize, color, radius and
// the animation hook used by MaterialLoadingIndicator.
Rectangle {
    id: root

    enum Shape {
        Circle,
        Square,
        Slanted,
        Arch,
        Fan,
        Arrow,
        SemiCircle,
        Oval,
        Pill,
        Triangle,
        Diamond,
        ClamShell,
        Pentagon,
        Gem,
        Sunny,
        VerySunny,
        Cookie4Sided,
        Cookie6Sided,
        Cookie7Sided,
        Cookie9Sided,
        Cookie12Sided,
        Ghostish,
        Clover4Leaf,
        Clover8Leaf,
        Burst,
        SoftBurst,
        Boom,
        SoftBoom,
        Flower,
        Puffy,
        PuffyDiamond,
        PixelCircle,
        PixelTriangle,
        Bun,
        Heart
    }

    property var shape: Shape.Circle
    property double implicitSize
    implicitHeight: implicitSize
    implicitWidth: implicitSize
    radius: Math.min(width, height) / 2
    property var animation: null
}
