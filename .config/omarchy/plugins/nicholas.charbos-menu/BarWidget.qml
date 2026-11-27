import QtQuick
import QtQuick.Shapes
import qs.Ui

// The charbOS "Spark" mark (spark-mono.svg, 64x64 viewBox) drawn in the bar's
// foreground colour, so it follows the active Omarchy theme. Clicks behave like
// the stock omarchy.menu button, which still owns the menu itself.
BarWidget {
  id: root
  moduleName: "nicholas.charbos-menu"

  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar

    iconComponent: Component {
      Shape {
        width: 64
        height: 64
        preferredRendererType: Shape.CurveRenderer

        // Arc: M47.32 19.14 A20 20 0 1 0 47.32 44.86
        ShapePath {
          strokeColor: button.foreground
          strokeWidth: 8
          capStyle: ShapePath.RoundCap
          fillColor: "transparent"
          startX: 47.32; startY: 19.14
          PathArc {
            x: 47.32; y: 44.86
            radiusX: 20; radiusY: 20
            useLargeArc: true
            direction: PathArc.Counterclockwise
          }
        }

        // Ember dot: circle cx 55, cy 32, r 5
        ShapePath {
          strokeColor: "transparent"
          strokeWidth: 0
          fillColor: button.foreground
          PathAngleArc {
            centerX: 55; centerY: 32
            radiusX: 5; radiusY: 5
            startAngle: 0; sweepAngle: 360
          }
        }
      }
    }

    onPressed: function(mouseButton) {
      if (!root.bar) return
      if (mouseButton === Qt.RightButton) root.bar.run("xdg-terminal-exec")
      else root.bar.run("omarchy-shell shell toggle omarchy.menu '{\"menu\":\"root\"}'")
    }
  }
}
