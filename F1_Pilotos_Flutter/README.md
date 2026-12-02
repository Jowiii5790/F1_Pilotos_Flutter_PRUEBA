# F1 Pilotos - Flutter + OpenF1

Aplicacion movil de la actividad IA 03-2 de M0489. Parte de la estructura Flutter del proyecto de ejemplo facilitado y se adapta a una lista de pilotos de Formula 1.

## Funcionalidades

- Consulta los pilotos de la ultima sesion disponible usando OpenF1 API.
- Muestra dorsal, nombre, escuderia, siglas, color del equipo y fotografia cuando la API la proporciona.
- Permite buscar por nombre, escuderia o dorsal.
- Abre una ficha de detalle y permite asignar una valoracion de 0 a 10.
- Permite anadir manualmente un piloto.
- Muestra un mensaje y permite volver a intentar cuando falla la conexion.

## Requisitos

- Flutter instalado y configurado.
- Android Studio o Visual Studio Code.
- Un emulador Android o un dispositivo con depuracion USB.
- Conexion a Internet.

## Ejecutar

1. Abre esta carpeta en VS Code o Android Studio.
2. En un terminal situado en la carpeta del proyecto ejecuta:

   ```bash
   flutter pub get
   flutter devices
   flutter run
   ```

3. Para comprobar los tests del modelo:

   ```bash
   flutter test
   ```

## API utilizada

OpenF1, endpoint de pilotos:

`https://api.openf1.org/v1/drivers?session_key=latest`

Documentacion: https://openf1.org/docs/

La llamada usa `session_key=latest` para obtener los pilotos de la ultima sesion disponible. Los datos historicos desde 2023 son gratuitos y no requieren una clave. La API limita el uso gratuito a 3 peticiones por segundo y 30 por minuto; por eso la app solo consulta al iniciar o cuando se pulsa reintentar.

## Estructura principal

```text
lib/
  main.dart
  models/
    piloto.dart
  services/
    openf1_service.dart
  screens/
    lista_pilotos_screen.dart
    detalle_piloto_screen.dart
    alta_piloto_screen.dart
  widgets/
    foto_piloto.dart
test/
  piloto_test.dart
```

## Consideraciones

- Las valoraciones y los pilotos creados manualmente se guardan en memoria mientras la aplicacion esta abierta. No se envian ni guardan en OpenF1.
- Para mostrar una foto, la app utiliza `headshot_url`. Si la API devuelve `null` o la imagen no carga, se muestran las siglas del piloto.
- OpenF1 es un proyecto independiente y no esta afiliado a Formula 1, FIA o Formula One Management.
- La carpeta `docs/previews` contiene vistas previas ilustrativas de las pantallas. No son capturas obtenidas de un emulador en ejecucion.
