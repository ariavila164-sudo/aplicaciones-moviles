# Los Cuatro Retos

Cuatro mini apps de Flutter para practicar consumo de APIs HTTP, parseo de JSON y estados de carga, reunidas en un solo hub.


| Reto | App | API | ¿API key? |
| --- | --- | --- | --- |
| 01 | Cine según tu ánimo | TMDB (opcional) + iTunes Search | No para iTunes; opcional para TMDB |
| 02 | Meme de gato | [Cataas](https://cataas.com/) | No |
| 03 | Clima minimalista | [Open-Meteo](https://open-meteo.com/) | No |
| 04 | Crypto en tiempo real | [CoinGecko](https://www.coingecko.com/en/api) | No |

La app abre en un hub con las cuatro tarjetas. Cada reto vive en su propia pantalla y su propio servicio de API.

## Retos

### 01 · Cine según tu ánimo
- Selecciona un estado de ánimo (reír, acción, amor, miedo, sci-fi, animación) y la app busca una película al azar.
- Muestra póster, backdrop, sinopsis, año y rating cuando la fuente lo permite.
- Puedes cambiar de película con **Otra al azar** o tocar cualquier póster de la lista.
- **Dónde verla** abre el tráiler y las opciones legales para verla: con iTunes, la ficha de Apple TV; con TMDB, las plataformas de streaming, renta y compra reportadas por JustWatch, además del tráiler oficial de YouTube.
- Sin API key usa la **cartelera de iTunes** (sin autenticación). Si agregas una clave v3 de TMDB, consulta tendencias, géneros y ratings reales.
- Si TMDB falla, vuelve automáticamente a iTunes y lo avisa en pantalla.

> **Sobre la reproducción:** TMDB e iTunes solo entregan metadatos y enlaces. La app no puede transmitir películas completas ni las aloja; **Dónde verla** abre el tráiler o la página oficial del proveedor en el navegador o la app correspondiente para que alquiles, compres o te suscribas de forma legal.

Configura TMDB de cualquiera de estas dos formas:

```bash
flutter run --dart-define=TMDB_API_KEY=tu_api_key_v3
```

O abre la pantalla del reto, toca el ícono de la llave y pega la clave. La clave se guarda solo durante la sesión actual (útil para demos). La clave se obtiene en `themoviedb.org → Ajustes → API`.

### 02 · Meme de gato
- Escribe una frase (máximo 60 caracteres) y Cataas la dibuja sobre un gato aleatorio.
- Filtros disponibles: original, mono, sepia, blur y pixel.
- El botón **Ver URL generada** muestra la URL exacta que se construye con la frase codificada y los query parameters. También puedes copiarla.
- Cada petición usa un cache-buster para que Flutter no reutilice la imagen anterior.

URL base:

```text
https://cataas.com/cat/says/{frase}?fontSize=44&fontColor=white&width=900&height=900&filter=mono
```

### 03 · Clima minimalista
- Busca una ciudad con el geocodificador de Open-Meteo. Si hay varias coincidencias, muestra un selector.
- Clima actual, sensación térmica, humedad, viento, probabilidad de lluvia, próximas horas y pronóstico de 6 días.
- Todo funciona sin API key. La geolocalización automática quedó fuera porque era opcional; se puede agregar después con `geolocator` y reutilizar `WeatherService.fetchWeather`.
- La API original del reto era OpenWeatherMap; Open-Meteo se eligió para que el reto funcione al instante sin registro.

### 04 · Crypto en tiempo real
- Precios actuales de Bitcoin, Ethereum y Solana en USD, con cambio de 24 h.
- Escribe un monto o usa los atajos de $10, $50, $100 y $500 para ver cuántas fracciones de cada moneda comprarías.
- El cálculo es local: `monto / precio`. No se ejecutan compras.
- Actualización manual con el botón de refresh o deslizando hacia abajo. CoinGecko puede limitar solicitudes (error 429); la app lo explica.

## Ejecutar

```bash
flutter pub get
flutter run
```

Para web:

```bash
flutter run -d chrome
```

Para Android, conecta un dispositivo o abre un emulador y revisa su id con `flutter devices`; después:

```bash
flutter run -d <id-del-dispositivo>
```

La app necesita conexión a internet. El permiso `INTERNET` ya está declarado en Android.

## Pruebas

```bash
flutter analyze
flutter test
```

Las pruebas cubren:

- Formato de dinero, fracciones y parseo de montos.
- Construcción y codificación de la URL de Cataas.
- Parseo de TMDB, fallback a iTunes y códigos de error.
- Enlaces de iTunes y selección de tráiler/proveedores de TMDB para **Dónde verla**.
- Parseo del clima actual, horario y diario de Open-Meteo.
- Precios de CoinGecko y error 429.
- Renderizado de las cuatro pantallas con respuestas simuladas, incluida la hoja de opciones para ver una película.

## Estructura

```text
lib/
├── app.dart
├── main.dart
├── core/
│   ├── formatters.dart        # dinero, fracciones, fechas
│   ├── theme.dart             # tema oscuro y paleta
│   └── widgets.dart           # fondo, paneles, pills, estados
└── features/
    ├── home/home_screen.dart
    ├── movies/
    │   ├── movies_screen.dart
    │   ├── movie_models.dart
    │   └── movie_service.dart
    ├── memes/
    │   ├── memes_screen.dart
    │   └── meme_service.dart
    ├── weather/
    │   ├── weather_screen.dart
    │   ├── weather_models.dart
    │   └── weather_service.dart
    └── crypto/
        ├── crypto_screen.dart
        ├── crypto_models.dart
        └── crypto_service.dart
```

## Decisiones técnicas

- **HTTP con `package:http`**: una capa de servicio por reto, con `http.Client` inyectable para probar sin red.
- **Sin claves obligatorias**: las cuatro pantallas se pueden mostrar en una demo. TMDB es un extra.
- **Estados de UI explícitos**: carga, error con reintento, contenido y refresco sin borrar la información anterior.
- **Parseo defensivo**: las APIs gratuitas pueden cambiar o devolver campos vacíos; los servicios validan listas y números antes de construir los modelos.
- **Enlaces externos con `url_launcher`**: los tráilers y las fichas de proveedores se abren fuera de la app. No se intenta incrustar contenido protegido ni descargar películas.
- **Diseño**: Material 3, tema oscuro, halos de color, tarjetas y tipografía consistente en todo el hub.

## Notas

- CoinGecko y Cataas son APIs públicas con límites. Si una respuesta falla, espera unos segundos y reintenta.
- Los pósters de iTunes y TMDB se cargan desde sus CDN; las imágenes pueden no aparecer si no hay red, pero la tarjeta muestra un placeholder.
- Este proyecto es educativo. Los precios de crypto no son asesoría financiera.
