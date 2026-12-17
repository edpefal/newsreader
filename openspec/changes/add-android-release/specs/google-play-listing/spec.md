## Purpose
Define los requisitos de cumplimiento y de contenido que la ficha de Reevo en Google Play debe cumplir para poder publicarse y mantenerse, de modo que lo declarado en Play coincida con lo que la app hace.

## ADDED Requirements

### Requirement: Declaraciones coherentes con los datos que la app recolecta
El formulario Data safety y la política de privacidad SHALL declarar exactamente los datos que la app recolecta y con qué fin: la dirección de correo y el identificador de usuario de la cuenta, el contenido que el usuario guarda (fuentes, artículos leídos, favoritos, resúmenes), los eventos de producto y los informes de errores y diagnóstico enviados a servicios de terceros, y los datos de compra gestionados por Google Play y RevenueCat. Declarar la eliminación de datos SHALL ser coherente con el borrado de cuenta de la app.

#### Scenario: Revisión de Data safety
- **WHEN** se compara el formulario Data safety con los datos que la app envía a Supabase, PostHog, Sentry y RevenueCat
- **THEN** cada categoría de datos enviada está declarada, y no hay declaraciones de datos que la app no recolecta

#### Scenario: Política de privacidad vigente
- **WHEN** se abre la URL de la política de privacidad declarada en la ficha
- **THEN** es pública y menciona los mismos datos y terceros que Data safety

### Requirement: Borrado de cuenta accesible desde la app y desde la web
La ficha SHALL declarar una URL web para solicitar el borrado de la cuenta (ver `web-support-page`), y la app SHALL seguir permitiendo borrarla desde Ajustes en Android con el mismo comportamiento que en las demás plataformas.

#### Scenario: Borrado de cuenta desde Android
- **WHEN** un usuario confirma el borrado de su cuenta en Ajustes en Android
- **THEN** se eliminan sus datos igual que en iOS y se cierra la sesión

### Requirement: Acceso del revisor a la app
La ficha SHALL dar a los revisores de Google Play una forma de entrar a la app sin depender de la cuenta personal del desarrollador: una cuenta de prueba cuyo acceso funcione en el build revisado, con instrucciones en las notas de acceso, y SHALL indicar cómo probar las suscripciones sin cobro real.

#### Scenario: Revisor inicia sesión
- **WHEN** un revisor sigue las instrucciones de acceso de la ficha
- **THEN** entra a la app con la cuenta de prueba y ve contenido en el Inbox

### Requirement: Ficha localizada y fiel a la app
La ficha SHALL tener título, descripción corta y descripción completa en inglés, español y francés, además del ícono, el gráfico destacado y las capturas de teléfono (y de tableta si la app las admite), y SHALL describir el plan gratuito y el Premium con los mismos límites que la app aplica: 2 resúmenes de artículo al día y el resumen diario los lunes en el plan gratuito; hasta 25 resúmenes de artículo al día y el resumen diario todos los días con Premium. Las capturas SHALL NOT mostrar datos personales reales (como un correo).

#### Scenario: Revisión de la ficha antes de enviar
- **WHEN** se revisa la ficha de Google Play antes de enviarla a producción
- **THEN** los tres idiomas están completos, las capturas no muestran datos personales y la descripción no promete funciones que Android no tiene

### Requirement: Declaraciones de la categoría y del contenido
La ficha SHALL completar la clasificación de contenido, la audiencia objetivo (sin dirigirla a menores), la declaración de anuncios (la app no muestra anuncios) y la declaración de app de noticias, de forma coherente con la categoría de Noticias elegida para la app en la tienda de Apple.

#### Scenario: Envío a revisión de Play
- **WHEN** se envía la app a producción en Play Console
- **THEN** no quedan declaraciones obligatorias pendientes que bloqueen la publicación
