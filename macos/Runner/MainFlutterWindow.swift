import Cocoa
import FlutterMacOS
import WebKit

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

  /// `WKWebView` solo atiende `⌘C`/`⌘X`/`⌘V`/`⌘A` si un ítem del menú nativo
  /// declara ese atajo y dispara la acción. El menú de Reevo lo arma Flutter
  /// (`PlatformMenuBar`) y sus ítems de Edición no declaran atajo a propósito
  /// (si lo hicieran, el sistema lo reclamaría y los campos de texto de
  /// Flutter dejarían de recibirlo), así que el artículo web no podía copiar.
  /// Aquí esos atajos se reenvían como acciones nativas solo cuando el foco
  /// está dentro de un `WKWebView`; en cualquier otro caso no se toca nada.
  private static let webViewActions: [String: Selector] = [
    "c": #selector(NSText.copy(_:)),
    "x": #selector(NSText.cut(_:)),
    "v": #selector(NSText.paste(_:)),
    "a": #selector(NSText.selectAll(_:)),
  ]

  override func performKeyEquivalent(with event: NSEvent) -> Bool {
    let modifiers = event.modifierFlags.intersection(.deviceIndependentFlagsMask)
    if modifiers == .command,
      let key = event.charactersIgnoringModifiers?.lowercased(),
      let action = MainFlutterWindow.webViewActions[key],
      isFirstResponderInsideWebView(),
      NSApp.sendAction(action, to: nil, from: nil)
    {
      return true
    }
    return super.performKeyEquivalent(with: event)
  }

  private func isFirstResponderInsideWebView() -> Bool {
    var responder = firstResponder
    while let current = responder {
      if current is WKWebView { return true }
      responder = (current as? NSView)?.superview
    }
    return false
  }
}
