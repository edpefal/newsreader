import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  // Mínimo en el que la UI sigue siendo usable (layout compacto con drawer) e
  // inicial por encima de los 840dp del breakpoint "expanded", para abrir ya
  // con rail y master-detail. Ver design.md del change `add-macos-support` (D6).
  private static let minContentSize = NSSize(width: 480, height: 640)
  private static let initialContentSize = NSSize(width: 1120, height: 760)

  override func awakeFromNib() {
    let flutterViewController = FlutterViewController()
    self.contentViewController = flutterViewController

    self.contentMinSize = MainFlutterWindow.minContentSize
    self.setContentSize(MainFlutterWindow.initialContentSize)
    self.center()

    RegisterGeneratedPlugins(registry: flutterViewController)

    super.awakeFromNib()
  }
}
