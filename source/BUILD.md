# Сборка Москва Транспорт и Метро 4.4

Приложение — WebView-оболочка: интерфейс лежит в `apktool-project/assets`, нативная часть — в
`apktool-project/smali` (включая `UpdateManager` для OTA-обновлений).

## Требования

- JDK (keytool, apksigner)
- apktool 2.7+
- aapt/aapt2, zipalign

## Пересборка

```bash
cd apktool-project
apktool b --use-aapt2 -o ../Transport-Moscow-v4.4-unsigned.apk .
zipalign -p -f 4 ../Transport-Moscow-v4.4-unsigned.apk ../Transport-Moscow-v4.4-aligned.apk
apksigner sign --ks /path/to/moscowtransit.keystore --ks-key-alias moscowtransit \
  --ks-pass pass:ПАРОЛЬ --key-pass pass:ПАРОЛЬ \
  --out ../Transport-Moscow-v4.4.apk ../Transport-Moscow-v4.4-aligned.apk
```

## Важно

- Все следующие версии нужно подписывать тем же ключом, иначе OTA-обновление не установится.
- Ключ подписи (`moscowtransit.keystore`) в репозитории не хранится.
- После выпуска новой версии обновите `version.json` в корне репозитория и загрузите APK в Releases.

## OTA

`UpdateManager` читает `https://raw.githubusercontent.com/s0kkia/Transport-Moscow/main/version.json`,
сравнивает `versionCode` с установленным, скачивает APK через `DownloadManager`, сверяет `sha256` и открывает установщик.
Проверка запускается на старте и при возврате в приложение (`MainActivity.onResume`), а также вручную из меню и справки.

Smali `UpdateManager` собран из `source/UpdateManager.java` через `javac`, R8/D8 (`--min-api 28`) и `baksmali`;
в проекте лежат только итоговые smali-классы `UpdateManager*`.
