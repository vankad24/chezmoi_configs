function setup-cron -d "Setup periodic cron folders in /opt/cron-scripts"

# setup-cron.fish — настройка cron + run-parts и каталогов /opt/cron-scripts
# Требуется fish >= 3.0. Скрипт запускается так: fish setup-cron.fish
# Поддерживаются: Debian/Ubuntu, RHEL/CentOS/Fedora/Alma/Rocky, Alpine,
# openSUSE/Arch (cron.d-схема)


set -g BASE_DIR /opt/cron-scripts
set -g DIRS onreboot 1min 5min 15min hourly daily weekly monthly
set -g MARK_BEGIN "# BEGIN my-cron-scripts (managed by setup-cron.fish)"
set -g MARK_END "# END my-cron-scripts"

function log
    printf '\033[1;32m[+]\033[0m %s\n' (string join ' ' -- $argv)
end

function warn
    printf '\033[1;33m[!]\033[0m %s\n' (string join ' ' -- $argv) >&2
end

function die
    printf '\033[1;31m[x]\033[0m %s\n' (string join ' ' -- $argv) >&2
    return 1
end

# ---------------------------------------------------------------------------
# 0. Определение дистрибутива
# (fish не умеет делать `source` для sh-файлов, поэтому читаем os-release через sed)
# ---------------------------------------------------------------------------
set -g DISTRO_ID unknown
set -g DISTRO_LIKE ""
if test -r /etc/os-release
    set -l id (sed -n 's/^ID=//p' /etc/os-release | head -n1 | tr -d '"')
    set -l like (sed -n 's/^ID_LIKE=//p' /etc/os-release | head -n1 | tr -d '"')
    test -n "$id"; and set DISTRO_ID $id
    set DISTRO_LIKE $like
end
if test -n "$DISTRO_LIKE"
    log "Дистрибутив: $DISTRO_ID (like: $DISTRO_LIKE)"
else
    log "Дистрибутив: $DISTRO_ID"
end

# is_distro alpine | is_distro debian ubuntu ...
function is_distro
    set -l all (string split ' ' -- "$DISTRO_ID $DISTRO_LIKE")
    for d in $argv
        contains -- $d $all; and return 0
    end
    return 1
end

# install_pkg <apt-пакет> <rpm-пакет>
function install_pkg
    if command -v apt-get >/dev/null 2>&1
        sudo apt-get update -qq; and sudo apt-get install -y $argv[1]
    else if command -v dnf >/dev/null 2>&1
        sudo dnf install -y $argv[2]
    else if command -v yum >/dev/null 2>&1
        sudo yum install -y $argv[2]
    else if command -v zypper >/dev/null 2>&1
        sudo zypper --non-interactive install cron
    else if command -v pacman >/dev/null 2>&1
        sudo pacman -Sy --noconfirm cronie
    else if command -v apk >/dev/null 2>&1
        sudo apk add --no-cache busybox
    else
        return 1
    end
end

# ---------------------------------------------------------------------------
# 1. Проверка cron, run-parts и поиск конфигурации
# ---------------------------------------------------------------------------
function find_cron_bin
    command -v cron 2>/dev/null; or command -v crond 2>/dev/null; or true
end

set -g CRON_BIN (find_cron_bin)
if test -z "$CRON_BIN"
    warn "cron не найден, пробую установить..."
    install_pkg cron cronie; or die "Не удалось установить cron. Установите вручную."
    set CRON_BIN (find_cron_bin)
    test -n "$CRON_BIN"; or die "cron так и не появился в системе."
end
log "cron: $CRON_BIN"

set -g RUN_PARTS (command -v run-parts 2>/dev/null)
if test -z "$RUN_PARTS"
    warn "run-parts не найден, пробую установить..."
    install_pkg debianutils crontabs; or true
    set RUN_PARTS (command -v run-parts 2>/dev/null)
    test -n "$RUN_PARTS"; or die "run-parts не найден (Debian: debianutils, RHEL: crontabs, Alpine: busybox)."
end
log "run-parts: $RUN_PARTS"

log "Поиск конфигурации cron:"
set -l found_any 0
for p in /etc/crontab /etc/cron.d /etc/crontabs /etc/cron.hourly /etc/cron.daily \
         /etc/periodic /var/spool/cron /var/spool/cron/crontabs
    if test -e $p
        echo "    найдено: $p"
        set found_any 1
    end
end
test $found_any -eq 1; or warn "Стандартные пути конфигурации cron не найдены (будут созданы при необходимости)."

# ---------------------------------------------------------------------------
# 2. Каталоги /opt/cron-scripts/*
# ---------------------------------------------------------------------------
log "Создаю каталоги в $BASE_DIR"
for d in $DIRS
    sudo mkdir -p "$BASE_DIR/$d"; or die "Не удалось создать $BASE_DIR/$d"
    sudo chmod 755 "$BASE_DIR/$d"
end
sudo chmod 755 $BASE_DIR

# ---------------------------------------------------------------------------
# 3-5. Формирование crontab и добавление (идемпотентно)
# ---------------------------------------------------------------------------
# Режим: alpine (/etc/crontabs/root, без поля пользователя)
#        или crond (/etc/cron.d/my-cron-scripts, с полем пользователя)
set -g MODE crond
if is_distro alpine
    set MODE alpine
else if test -d /etc/crontabs; and not test -d /etc/cron.d
    set MODE alpine
end
log "Режим записи crontab: $MODE"

# $argv[1] — поле пользователя ("root " для cron.d, пусто для alpine)
# Строки в двойных кавычках, чтобы fish не раскрывал `*` как glob.
function gen_entries
    set -l u "$argv[1]"
    printf '%s\n' \
        "$MARK_BEGIN" \
        "@reboot     $u$RUN_PARTS $BASE_DIR/onreboot" \
        "*       *       *       *       *       $u$RUN_PARTS $BASE_DIR/1min" \
        "*/5     *       *       *       *       $u$RUN_PARTS $BASE_DIR/5min" \
        "*/15    *       *       *       *       $u$RUN_PARTS $BASE_DIR/15min" \
        "0       *       *       *       *       $u$RUN_PARTS $BASE_DIR/hourly" \
        "0       2       *       *       *       $u$RUN_PARTS $BASE_DIR/daily" \
        "0       3       *       *       6       $u$RUN_PARTS $BASE_DIR/weekly" \
        "0       5       1       *       *       $u$RUN_PARTS $BASE_DIR/monthly" \
        "$MARK_END"
end

if test "$MODE" = alpine
    set -g TARGET /etc/crontabs/root
    sudo mkdir -p /etc/crontabs
    sudo touch $TARGET
    # /etc/crontabs/root имеет права 600, читать его тоже нужно через sudo
    if sudo grep -qF -- "$MARK_BEGIN" $TARGET
        log "Записи уже есть в $TARGET — пропускаю."
    else
        # Дописываем в конец, чтобы не затереть штатные записи (periodic и т.д.)
        # Перенаправление >> выполняется от текущего пользователя, поэтому sudo tee -a
        begin
            echo
            gen_entries ""
        end | sudo tee -a $TARGET >/dev/null
        sudo chmod 600 $TARGET
        log "Записи добавлены в $TARGET"
    end
else
    set -g TARGET /etc/cron.d/my-cron-scripts # имя без точек — требование Debian
    sudo mkdir -p /etc/cron.d
    if test -f $TARGET; and grep -qF -- "$MARK_BEGIN" $TARGET
        log "Записи уже есть в $TARGET — пропускаю."
    else
        begin
            echo "SHELL=/bin/sh"
            echo "PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
            echo
            gen_entries "root "
        end | sudo tee $TARGET >/dev/null
        sudo chmod 644 $TARGET
        sudo chown root:root $TARGET 2>/dev/null; or true
        log "Файл создан: $TARGET"
    end
end

# ---------------------------------------------------------------------------
# 6. Включение и запуск службы
# ---------------------------------------------------------------------------
if command -v systemctl >/dev/null 2>&1; and test -d /run/systemd/system
    # Debian/Ubuntu/SUSE: cron, RHEL/Arch: crond
    set -l svc ""
    for s in cron crond cronie
        if systemctl list-unit-files "$s.service" 2>/dev/null | grep -q "^$s.service"
            set svc $s
            break
        end
    end
    test -n "$svc"; or set svc cron
    log "systemctl enable --now $svc"
    sudo systemctl enable --now $svc; or die "Не удалось включить службу $svc"
    sudo systemctl restart $svc; or true
else if command -v rc-service >/dev/null 2>&1
    log "OpenRC: запускаю crond"
    sudo rc-update add crond default; or true
    sudo rc-service crond start 2>/dev/null; or sudo rc-service crond restart; or true
else
    warn "Ни systemctl, ни rc-service не найдены — запустите cron вручную: $CRON_BIN"
end

# ---------------------------------------------------------------------------
log "Готово. Кладите исполняемые скрипты (chmod +x) в подкаталоги $BASE_DIR/*"
echo "    Важно: run-parts на Debian/Ubuntu игнорирует файлы с точкой в имени (например, backup.sh) —"
echo "    называйте скрипты так: backup, 10-cleanup, update_db"

end
