# CrossplatformFlutter

Каталог сущностей Wikidata на Flutter. Список и карточки загружаются через Wikidata Action API. Стартовая подборка содержит 20 идентификаторов из ЛР2. Поиск по названию и псевдонимам охватывает Wikidata.

## Запуск в браузере

```bash
flutter pub get
flutter run -d edge --web-port 8080
```

Используйте один и тот же браузер, адрес и порт при повторных запусках. Хранилище браузера привязано к адресу страницы.

Для проверки перезагрузки через **F12 → Network → Offline** запустите собранную веб-версию. Сборка включает локальные ресурсы Flutter, а service worker сохраняет файлы интерфейса для повторного запуска.

```bash
flutter build web --no-web-resources-cdn
python -m http.server 8080 --bind 127.0.0.1 --directory build/web
```

Откройте `http://127.0.0.1:8080` с подключением к сети и дождитесь появления списка, прежде чем переключить **Offline** и обновить страницу.

## Запуск на Windows

Нужна Visual Studio с компонентом «Разработка классических приложений на C++». Для Flutter-плагинов на Windows нужны символические ссылки. Если Flutter запросит Developer Mode, включите его в параметрах Windows.

```bash
flutter pub get
flutter run -d windows
```

В разделе «Избранное» кнопка экспорта скачивает `wikidata-favorites.json` в браузере. На Windows приложение сохраняет файл на диск и показывает его полный путь.

## Проверки

```bash
flutter analyze
dart run tool/check_arb.dart
```

После изменения DTO перегенерируйте JSON-сериализацию командой `dart run build_runner build`.
