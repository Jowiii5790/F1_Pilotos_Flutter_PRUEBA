# Guion para el video - F1 Pilotos

1. Presentar la aplicacion F1 Pilotos y explicar que se ha adaptado la actividad de lista de personajes al tema de Formula 1.
2. Ensenar la documentacion de OpenF1 y la URL utilizada:
   `https://api.openf1.org/v1/drivers?session_key=latest`
3. Ensenar un ejemplo de JSON y explicar `driver_number`, `first_name`, `last_name`, `team_name`, `team_colour` y `headshot_url`.
4. Abrir `lib/models/piloto.dart` y explicar la clase `Piloto` y `fromJson()`.
5. Abrir `lib/services/openf1_service.dart` y explicar la peticion HTTP y la conversion de JSON.
6. Ejecutar la aplicacion en el emulador y mostrar la lista y el buscador.
7. Entrar en un piloto, mover el Slider y guardar la valoracion.
8. Abrir el formulario, anadir un piloto de prueba y mostrarlo en la lista.
9. Terminar explicando la estructura de carpetas y las pruebas incluidas.

Importante: graba el video despues de ejecutar `flutter run` y muestra capturas o imagenes reales del emulador. Las imagenes de `docs/previews` son vistas previas ilustrativas, no capturas de la app ejecutada.
