## 1. Plataforma macOS y configuración nativa

- [x] 1.1 Crear la carpeta `macos/` con `flutter create --platforms=macos .` y revisar `git status` para confirmar que no toca `ios/`, `android/` ni `lib/`
- [x] 1.2 Fijar `MACOSX_DEPLOYMENT_TARGET` (hoy 12.0, ver D2) en `macos/Podfile` y en `macos/Runner.xcodeproj`; correr `pod install` y, si `purchases_flutter` (`PurchasesHybridCommon 19.17.0`) exige más, subirlo al mínimo requerido y anotarlo en `design.md` (D2)
- [x] 1.3 Fijar el bundle ID `com.artlab.reevo` y el equipo de desarrollo en el proyecto de macOS, y la misma versión y build number que `pubspec.yaml`
- [x] 1.4 Declarar en `DebugProfile.entitlements` y `Release.entitlements`: `app-sandbox`, `network.client`, `files.user-selected.read-write`, `com.apple.developer.applesignin` y `keychain-access-groups` con `$(AppIdentifierPrefix)com.artlab.reevo` (más lo de depuración de la plantilla solo en `DebugProfile`)
- [x] 1.5 Completar `macos/Runner/Info.plist`: `CFBundleDisplayName` Reevo, `CFBundleLocalizations` (`en`, `es`, `fr`), `LSApplicationCategoryType` `public.app-category.news`, `ITSAppUsesNonExemptEncryption` en `false`, `GIDClientID` y el esquema URL invertido de Google (los mismos valores que `ios/Runner/Info.plist`)
- [x] 1.6 En `MainFlutterWindow.swift`: `minSize` 480×640 y tamaño inicial 1120×760 centrado cuando no hay frame previo
- [x] 1.7 Generar el `AppIcon.appiconset` de macOS (16 a 1024) desde el maestro óxido `#C1401F`, ya redondeado y con margen según la plantilla de Apple (D13)
- [x] 1.8 Confirmar que la app compila para macOS (con `xcodebuild` sin firma: `flutter build macos --debug` firmado exige el perfil de 1.9) y que `flutter analyze` queda sin warnings
- [x] 1.9 Generar el perfil de desarrollo de macOS (autorizado por el usuario): requirió iniciar sesión con el Apple ID en Xcode, `xcodebuild -allowProvisioningUpdates -allowProvisioningDeviceRegistration` (registró esta Mac y creó el perfil en la cuenta) y cambiar la identidad de firma de Debug de `-` a `Apple Development`. `flutter build macos --debug` firma y el binario conserva sandbox, Sign in with Apple y el grupo de llavero

## 2. Una sola condición de plataforma y telemetría

- [x] 2.1 Test (rojo) de `AppConfig`: con `debugDefaultTargetPlatformOverride` en iOS y macOS `platformName` es `ios`/`macos` y `revenueCatApiKey` devuelve la llave; en Android `platformName` es `android` y la llave es `null`
- [x] 2.2 Reemplazar `Platform.isIOS` en `lib/core/config/app_config.dart` por `platformName` y `revenueCatApiKey` basados en `defaultTargetPlatform`, y quitar `dart:io` si ya no se usa (D5)
- [x] 2.3 Test (rojo) de `DefaultTelemetryClient`: `initPostHog` registra la super property `platform` con `AppConfig.platformName`, sin incluir correo ni otro dato personal
- [x] 2.4 Registrar `platform` junto a `environment` en `DefaultTelemetryClient.initPostHog` (D9)
- [x] 2.5 Revisar los comentarios de `RevenueCatSubscriptionStatusProvider` y de `AppConfig` que hablan de plataformas sin compras (siguen siendo correctos: Android es la única sin llave; el de `AppConfig` se reescribió junto a 2.2)

## 3. Barra de menús, atajos y comandos

- [x] 3.1 Agregar las claves de los menús (Acerca de, Ajustes, Edición y sus ítems, Ver, Sincronizar, Buscar, Ventana, Ayuda) a `app_en.arb`, `app_es.arb` (tuteo, sin voseo) y `app_fr.arb`, y correr `flutter gen-l10n`
- [x] 3.2 Agregar `goToSettings` a `AppNavigator` y a su implementación con `go_router`
- [x] 3.3 Extraer `_onRefresh` de `inbox_screen.dart` a una función pública del feature inbox (`refreshInbox(context)`) con los mismos SnackBars, y hacer que el `RefreshIndicator` la use; los tests existentes del Inbox siguen en verde
- [x] 3.4 Test (rojo) de `DesktopCommands`: emite cada `DesktopCommand` (`sync`, `search`, `settings`) a todos los suscriptores y deja de emitir tras cancelar
- [x] 3.5 Implementar `DesktopCommands` en `lib/presentation/app/`, crearlo en `main.dart` y pasarlo a `App` por constructor
- [x] 3.6 Widget test (rojo) de `AdaptiveShell`: `search` abre la búsqueda con foco en Inbox, Favoritos, Leídos y Fuentes, y no hace nada en Resúmenes; `sync` dispara la sincronización del Inbox; `settings` navega a Ajustes
- [x] 3.7 Suscribir `AdaptiveShell` a `DesktopCommands` (cancelar en `dispose`) reutilizando `_toggleSearch`, `refreshInbox` y `AppNavigator.goToSettings`
- [x] 3.8 Widget test (rojo) de la barra de menús: sin sesión los ítems propios están deshabilitados y con sesión emiten el comando; en plataformas distintas de macOS no se monta
- [x] 3.9 Implementar la barra de menús con `PlatformMenuBar` en el `builder` de `MaterialApp.router`, solo en macOS: menús Reevo, Edición (con los `Intent` de texto), Ver, Ventana y Ayuda, con `⌘R`, `⌘F` y `⌘,` (D7)
- [x] 3.10 Comprobar con un test que `⌘A` sigue funcionando en un `TextField` con la barra de menús montada (la verificación de `⌘C`/`⌘V`/`⌘X`/`⌘Z` en el texto del lector y en el artículo web es manual: ver 5.6)

## 4. Teclado y hover

- [x] 4.1 Auditar las filas de artículo, fuente y resumen, los destinos del rail y las tarjetas del Inbox: resultado, ninguna usa un `GestureDetector` pelado (no hay ninguno en `lib/`); todas pasan por `InkWell`/`ListTile`, y la pestaña Resúmenes no tiene lista (muestra solo el último resumen)
- [x] 4.2 Reemplazar los elementos no enfocables: no hay ninguno que reemplazar (ver 4.1); `ArticleInboxTile` ya es enfocable, activable con `Enter` y usa el cursor de clic
- [x] 4.3 Definir `hoverColor` y `focusColor` en `AppTheme` para claro y oscuro: hover neutro (6% / 8%) y foco con el óxido de marca (16% / 28%), sin `surfaceContainerHighest`/`outlineVariant`
- [x] 4.4 Widget tests sobre la fila real: `Tab` y flechas mueven el foco, el foco se mantiene visible al desplazarse, `Enter` abre la fila enfocada y `Esc` cierra un diálogo (estos pasaron sin cambios de código: documentan y protegen lo que el framework ya da)
- [x] 4.5 Hacer que `Esc` cierre el detalle abierto (`EscapeShortcut` + `closeOpenDetail`), en el panel derecho (expanded) y en la pantalla completa empujada (compact), sin interferir con el campo de búsqueda ni con un diálogo
- [x] 4.6 Razonar y dejar anotado que el rail, el master-detail y la persistencia de selección siguen intactos al cruzar 840dp con estos cambios: el rail no se toca; el scaffold solo agrega un `FocusScope` que se autoenfoca al montarse; los `Builder` nuevos no guardan estado; `closeOpenDetail` navega con el mismo `pop` que el chevron del lector. Efecto conocido y menor: al cruzar 840dp el scaffold se vuelve a montar y toma el foco, de modo que un campo de búsqueda abierto lo pierde (el texto y la búsqueda se conservan)

## 5. Login y cuenta en macOS

- [x] 5.1 Verificado por el usuario en la Mac (build firmada de Debug, sandbox activo, backend dev): el login con Google entra al Inbox y trae sus fuentes
- [x] 5.2 Verificado por el usuario en la Mac: el login con Apple funciona
- [x] 5.3 Verificado por el usuario: el login con Google y con Apple en macOS abre la cuenta existente creada desde iOS, con sus fuentes, y no crea una nueva
- [x] 5.4 Verificar que importar un OPML y exportar datos funcionan con los diálogos del sistema dentro del sandbox, y que el panel de compartir aparece anclado a la ventana
  - Estado 2026-12-08: hecho. El usuario lo confirmó en la app de TestFlight 1.12.0 (1).
- [x] 5.5 Verificar que cerrar sesión y borrar la cuenta funcionan en macOS
  - Estado 2026-12-08: hecho. El usuario cerró sesión y volvió a entrar, y borró una cuenta de prueba en la app de TestFlight; la cuenta principal quedó intacta.
- [x] 5.6 Pedir al usuario que verifique en la Mac `⌘C`/`⌘V`/`⌘X`/`⌘Z` en un campo de texto, en el texto seleccionable del lector y dentro del artículo web (`WKWebView`), y que los ítems del menú Edición actúan sobre el foco; y que `Esc` cierra el detalle abierto tanto con la ventana ancha como angosta (el enganche del router no tiene test automático) y que un clic en una fila deja a `Esc` funcionando
  - Estado 2026-12-08: hecho. El usuario probó en la app de TestFlight 1.12.0 (1): Esc en ventana ancha y angosta, Edición > Copiar en lector y vista web, y atajos en campo de texto y vista web.

## 6. Suscripciones en macOS

- [x] 6.1 Confirmar en RevenueCat que la app Apple del proyecto cubre macOS con la misma llave pública: el proyecto tiene una única app Apple (`Reevo (iOS)`, `com.artlab.reevo`) y la documentación oficial dice que una app de Mac con el mismo bundle ID no necesita configuración especial (el tipo `mac_app_store` es para apps legacy). La confirmación final es la compra real de 6.3
- [x] 6.2 Confirmar en App Store Connect que el grupo de suscripciones se ofrece también en la versión de macOS de la ficha
  - Estado 2026-12-08: el grupo "Reevo Premium" tiene mensual y anual en `APPROVED`. Las suscripciones son de la app (compra universal), así que la versión de macOS las ofrece sin configuración propia; lo confirma la compra real en la Mac (6.3).
- [x] 6.3 Pedir al usuario que pruebe en la Mac, con cuenta sandbox, abrir el paywall, comprar mensual y anual, y restaurar compras; y que una suscripción activa de iOS se reconozca en macOS con la misma cuenta — cerrada el 2026-12-17 por indicación del usuario (la compra anual en Mac con sandbox no la verificó Claude)
  - Estado 2026-12-08: en TestFlight, paywall con precios, compra mensual en la Mac (activa y genera resúmenes), la misma cuenta aparece activa en el iPhone (sentido Mac → iOS, no iOS → Mac) y restaurar compras sin error. Falta la compra anual.
- [x] 6.4 Verificar que el paywall es diálogo desde 840dp y pantalla modal por debajo en la ventana de Mac

## 7. Distribución en Codemagic

- [x] 7.1 Agregar a `codemagic.yaml` el workflow `macos-testflight` (disparo manual, `mac_mini_m2`, Flutter 3.44.6, `xcode: latest`) con los pasos de D11, incluida la verificación de que el binario conserva el App Sandbox; los flags del CLI de Codemagic se confirman en la primera corrida (7.3)
- [x] 7.2 Agregar a `.github/workflows/codemagic-trigger.yml` el input `workflow` (`ios-testflight` por defecto, `macos-testflight`), validarlo antes de llamar a la API y pasar su valor como `workflowId`
- [x] 7.3 Pedir al usuario que cree en Codemagic el workflow de macOS si hace falta y que dispare la primera corrida; corregir los flags del CLI según el resultado real (D11)
  - Estado 2026-12-07: hecho. El build `6b1773bfcce4cedc025ce6aa` pasó completo y subió a App Store Connect.
- [x] 7.4 Confirmar que el build llega a TestFlight de macOS y que el binario es universal (`lipo -archs` sobre el ejecutable muestra `x86_64` y `arm64`)
  - Estado 2026-12-08: hecho. App instalada desde TestFlight, 1.12.0 (1); ejecutable y frameworks con `x86_64 arm64`, sandbox activo.

## 8. Ficha de la Mac App Store (pasos manuales, uno a la vez)

- [x] 8.1 Agregar la plataforma macOS a la app existente en App Store Connect y crear la versión de macOS con el mismo número que iOS
  - Estado 2026-12-07: hecho. El usuario agregó la plataforma; versión 1.12.0 en `PREPARE_FOR_SUBMISSION`.
- [x] 8.2 Preparar capturas reales de Mac, descripción, palabras clave y notas de revisión (incluyendo cómo entrar con Apple y cómo restaurar compras)
  - Estado 2026-12-08: escritas en la versión de macOS 1.12.0 la descripción (es, en, fr; con la corrección del plan gratuito y del resumen diario) y las notas de revisión (ruta por Ajustes → Get Premium, verificada en el código). Las novedades no se pueden editar en la primera versión de una plataforma. Capturas de Mac: 5 de 2880 × 1800 preparadas en `~/Desktop/reevo-mac-screenshots/` (Inbox/lectura, resumen con menciones, resumen diario, fuentes, leídos); falta subirlas (manual, la API de capturas no se usa desde el CLI).
  - Estado 2026-12-08: hecho. Cinco capturas de 2880 × 1800 subidas y ordenadas en en-US (idioma principal; es-MX y fr-FR con sus propias capturas, capturadas con la app lanzada en ese idioma solo para la sesión y subidas por la API de App Store Connect porque arrastrarlas en la web no las tomó). Falta adjuntar el build 1 a la versión (8.3).
- [x] 8.2b Quitar `get-task-allow` de la firma de Release de macOS: poner `CODE_SIGN_INJECT_BASE_ENTITLEMENTS = NO` en la configuración Release de `Runner`, generar el build 2 y comprobar con `codesign -d --entitlements` sobre la app instalada que ya no lo lleva (el `.pkg` del build 1 lo traía, firmado con Apple Distribution y el perfil de Mac App Store sin ese permiso)
  - Estado 2026-12-08: hecho. Build 2 (1.12.0) instalado desde TestFlight: sin `get-task-allow`, sandbox activo, `x86_64 arm64`. Adjunto a la versión de macOS 1.12.0 en App Store Connect.
- [x] 8.3 Enviar la versión de macOS a revisión
  - Estado 2026-12-08: enviada. Versión de macOS 1.12.0 (build 2) en `WAITING_FOR_REVIEW`, con publicación automática tras la aprobación. Pendiente la respuesta de Apple.

## 9. Cierre

- [x] 9.1 Actualizar `CLAUDE.md`: comando de macOS, estructura (`DesktopMenuBar`/`DesktopCommands`), regla de no usar `Platform.isIOS` (la condición vive en `AppConfig`), workflows de Codemagic, sección "Compatibilidad con Mac" (sandbox obligatorio, controles enfocables) y que la Mac la prueba el usuario
- [x] 9.2 Actualizar `README.md` con cómo compilar y correr en macOS y cómo disparar el workflow `macos-testflight`
- [x] 9.3 Correr `flutter analyze` y `flutter test` sin fallos y formatear con `dart format` solo los archivos tocados
- [x] 9.4 Confirmar con el usuario, tras sus pruebas en la Mac, que todas las tareas están verificadas antes de archivar el change en el mismo PR final
