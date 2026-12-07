# Los Cuatro Retos

<!-- capturas-tests:inicio -->
## Capturas de las pruebas (caso por caso)

### `test/app_test.dart`

✅ 1 caso en verde.

✅ 1. el hub muestra las cuatro tarjetas de retos

![el hub muestra las cuatro tarjetas de retos](capturas/tests/casos/test_app_test__01.png)

### `test/core/formatters_test.dart`

✅ 6 casos en verde.

✅ 1. formatUsd agrupa miles y conserva dos decimales

![formatUsd agrupa miles y conserva dos decimales](capturas/tests/casos/test_core_formatters_test__01.png)

✅ 2. formatUsd maneja números negativos

![formatUsd maneja números negativos](capturas/tests/casos/test_core_formatters_test__02.png)

✅ 3. parseUsdAmount acepta enteros y formatos con separadores

![parseUsdAmount acepta enteros y formatos con separadores](capturas/tests/casos/test_core_formatters_test__03.png)

✅ 4. parseUsdAmount rechaza montos vacíos, inválidos o en cero

![parseUsdAmount rechaza montos vacíos, inválidos o en cero](capturas/tests/casos/test_core_formatters_test__04.png)

✅ 5. formatFraction ajusta los decimales según el tamaño de la fracción

![formatFraction ajusta los decimales según el tamaño de la fracción](capturas/tests/casos/test_core_formatters_test__05.png)

✅ 6. formatCryptoPrice usa decimales razonables

![formatCryptoPrice usa decimales razonables](capturas/tests/casos/test_core_formatters_test__06.png)

### `test/features/crypto/crypto_service_test.dart`

✅ 2 casos en verde.

✅ 1. parsea los precios y el cambio de 24 h de CoinGecko

![parsea los precios y el cambio de 24 h de CoinGecko](capturas/tests/casos/test_features_crypto_crypto_service_test__01.png)

✅ 2. convierte el error 429 en un mensaje entendible

![convierte el error 429 en un mensaje entendible](capturas/tests/casos/test_features_crypto_crypto_service_test__02.png)

### `test/features/memes/meme_service_test.dart`

✅ 2 casos en verde.

✅ 1. buildCataasUrl codifica la frase y agrega los parámetros visuales

![buildCataasUrl codifica la frase y agrega los parámetros visuales](capturas/tests/casos/test_features_memes_meme_service_test__01.png)

✅ 2. buildCataasUrl usa una frase por defecto cuando el texto está vacío

![buildCataasUrl usa una frase por defecto cuando el texto está vacío](capturas/tests/casos/test_features_memes_meme_service_test__02.png)

### `test/features/movies/movie_service_test.dart`

✅ 6 casos en verde.

✅ 1. iTunes se usa cuando no hay clave de TMDB

![iTunes se usa cuando no hay clave de TMDB](capturas/tests/casos/test_features_movies_movie_service_test__01.png)

✅ 2. iTunes reutiliza sus enlaces para «Dónde verla»

![iTunes reutiliza sus enlaces para «Dónde verla»](capturas/tests/casos/test_features_movies_movie_service_test__02.png)

✅ 3. TMDB devuelve tráiler oficial y plataformas por región

![TMDB devuelve tráiler oficial y plataformas por región](capturas/tests/casos/test_features_movies_movie_service_test__03.png)

✅ 4. TMDB avisa cuando no hay plataformas para la región

![TMDB avisa cuando no hay plataformas para la región](capturas/tests/casos/test_features_movies_movie_service_test__04.png)

✅ 5. TMDB se consulta con la clave y el género del ánimo

![TMDB se consulta con la clave y el género del ánimo](capturas/tests/casos/test_features_movies_movie_service_test__05.png)

✅ 6. si TMDB falla se muestra iTunes con un aviso

![si TMDB falla se muestra iTunes con un aviso](capturas/tests/casos/test_features_movies_movie_service_test__06.png)

### `test/features/weather/weather_service_test.dart`

✅ 3 casos en verde.

✅ 1. busca una ciudad y parsea el clima actual, por horas y diario

![busca una ciudad y parsea el clima actual, por horas y diario](capturas/tests/casos/test_features_weather_weather_service_test__01.png)

✅ 2. devuelve una lista vacía si la ciudad no existe

![devuelve una lista vacía si la ciudad no existe](capturas/tests/casos/test_features_weather_weather_service_test__02.png)

✅ 3. traduce los códigos WMO a etiquetas en español

![traduce los códigos WMO a etiquetas en español](capturas/tests/casos/test_features_weather_weather_service_test__03.png)

### `test/screens_test.dart`

✅ 4 casos en verde.

✅ 1. la pantalla de cine muestra tarjeta, banner y acciones

![la pantalla de cine muestra tarjeta, banner y acciones](capturas/tests/casos/test_screens_test__01.png)

✅ 2. la pantalla del clima muestra ciudad y pronósticos

![la pantalla del clima muestra ciudad y pronósticos](capturas/tests/casos/test_screens_test__02.png)

✅ 3. la pantalla de crypto convierte el monto al instante

![la pantalla de crypto convierte el monto al instante](capturas/tests/casos/test_screens_test__03.png)

✅ 4. la pantalla de memes muestra el editor y los filtros

![la pantalla de memes muestra el editor y los filtros](capturas/tests/casos/test_screens_test__04.png)

### Evidencia de fallos corregidos

❌ el hub muestra las cuatro tarjetas de retos

![Fallo: el hub muestra las cuatro tarjetas de retos](capturas/tests/fallos/app_test.png)

❌ buildCataasUrl usa una frase por defecto cuando el texto está vacío

![Fallo: buildCataasUrl usa una frase por defecto cuando el texto está vacío](capturas/tests/fallos/meme_service.png)

<!-- capturas-tests:fin -->
