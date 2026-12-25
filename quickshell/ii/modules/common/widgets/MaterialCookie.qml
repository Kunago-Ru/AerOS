import QtQuick

// Stub replacement: the original MaterialCookie was a ShapeCanvas-based cookie
// polygon backed by the qs.modules.common.widgets.shapes JS geometry library
// (material-shapes.js, offset.js, corner-rounding.js, rounded-polygon.js),
// which no longer exists and has no backup. This Rectangle-based stand-in
// exposes the same public API the cookie clock uses: sides, implicitSize and
// color (plus radius, which Rectangle provides natively).
Rectangle {
    id: root

    property int sides: 12
    property double implicitSize: 100
    implicitHeight: implicitSize
    implicitWidth: implicitSize
    radius: Math.min(implicitWidth, implicitHeight) * 0.25
}
