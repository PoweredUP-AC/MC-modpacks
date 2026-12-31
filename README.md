# Minecraft Modpacks

Репозиторий сборок Minecraft на базе **packwiz** для автосинхронизации модов и конфигов между клиентами (**Prism Launcher** / **PollyMC**) и Docker-серверами (**`itzg/minecraft-server`**).

Каждая сборка лежит в отдельной папке со своим `pack.toml`. Все команды `packwiz` выполняются из папки нужной сборки (`cd <pack-folder>`).

---

## Управление сборкой

### Добавление модов и ресурсов
* **Modrinth:** `packwiz modrinth add <slug-или-url>`
* **CurseForge:** `packwiz curseforge add <slug-или-url>`
* **Локальный `.jar`:** положить файл напрямую в `mods/`.

**Клиентские моды:** для модов, работающих только на клиенте (шейдеры, анимации, HUD), заменить в их `.pw.toml` файле `side = "both"` на `side = "client"`, чтобы сервер их не скачивал. Если клиентский мод лежит как прямой `.jar`, добавить его имя в `MODPACK_IGNORE_MODS` на сервере.

### Обновление и публикация
```bash
packwiz update <mod-name>   # обновить один мод (или --all для всех)
packwiz refresh             # пересчитать хеши в index.toml (обязательно после любых правок)
git add . && git commit -m "Update" && git push
```
*GitHub CDN обновляет `raw`-ссылки с задержкой 1–3 минуты после пуша.*

### Откат изменений
```bash
git revert HEAD --no-edit && git push
```

### Тестирование обновлений в отдельной ветке
```bash
git checkout -b dev
# внести изменения, выполнить packwiz refresh
git add . && git commit -m "Test update" && git push -u origin dev
```
Для проверки в тестовом клиенте и тестовом сервере заменить в ссылке на `pack.toml` ветку `/main/` на `/dev/`. После проверки влить в `main`:
```bash
git checkout main && git merge dev && git push
```

---

## Создание новой сборки

```bash
mkdir <new-pack> && cd <new-pack>
packwiz init --name "<Name>" --author "<Author>" --version "1.0.0" --mc-version "<1.21.1>" --modloader "<neoforge|fabric>"
```

---

## Подключение клиента (Prism / PollyMC)

1. Создать инстанс с нужной версией игры и загрузчиком.
2. В настройках инстанса (**Settings → Custom commands → Pre-launch command**) добавить (флаг `-g` скрывает окно при отсутствии ошибок):
   * **Linux:**
     ```bash
     "\$INST_JAVA" -jar /usr/share/java/packwiz/packwiz-installer-bootstrap.jar -g <RAW_URL_PACK_TOML>
     ```
   * **Windows** *(положив `packwiz-installer-bootstrap.jar` в корень лаунчера)*:
     ```cmd
     "\$INST_JAVA" -jar "../../packwiz-installer-bootstrap.jar" -g <RAW_URL_PACK_TOML>
     ```

---

## Подключение Docker-сервера (`itzg/minecraft-server`)

Переменные окружения для `docker-compose.yml`:
```yaml
PACKWIZ_URL: "<RAW_URL_PACK_TOML>"
REMOVE_OLD_MODS: "true"
MODPACK_IGNORE_MODS: "<имя-клиентского-jar>"
