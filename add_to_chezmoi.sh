#!/bin/bash

cd $(chezmoi source-path)
git add .
git commit -m "Auto add files"


#fish
chezmoi add ~/.config/fish/config.fish

chezmoi add ~/.config/fish/myfiles/

chezmoi add ~/.config/fish/completions/
chezmoi forget --force ~/.config/fish/completions/fisher.fish

chezmoi add ~/.config/fish/functions/
chezmoi forget --force ~/.config/fish/functions/fisher.fish

# Настройки KDE
# Темы, курсоры и оформление лучше переносить вручную (копировать папки с темами). Настройки внешнего вида сохраняются в файл
# ~/.config/kdeglobals Который лучше не переносить, может сломаться.
# plasma-org.kde.plasma.desktop-appletsrc тоже не переносить.

# Сочетания клавиш
chezmoi add ~/.config/kglobalshortcutsrc
chezmoi add ~/.local/share/kxmlgui5/konsole/konsoleui.rc
chezmoi add ~/.local/share/kxmlgui5/konsole/sessionui.rc
chezmoi add ~/.local/share/kxmlgui5/dolphin/dolphinui.rc

# Спящий режим и питание
chezmoi add ~/.config/powerdevilrc
chezmoi add ~/.config/kscreenlockerrc

# История недавних файлов
chezmoi add ~/.config/kactivitymanagerd-pluginsrc

# Звук
chezmoi add ~/.config/plasmaparc

# Уведомления
chezmoi add ~/.config/plasmanotifyrc

# Вирт. раб. столы, анимация дрожания, куб
chezmoi add ~/.config/kwinrc

# Индексация файлов
chezmoi add ~/.config/baloofilerc
chezmoi add ~/.config/krunnerrc

# Внешний вид konsole
chezmoi add ~/.config/konsolerc
chezmoi add ~/.local/state/konsolestaterc

# Профили konsole (Breath.colorscheme скопировал из папки /usr/share/konsole/)
chezmoi add ~/.local/share/konsole/MyBreath.colorscheme
chezmoi add ~/.local/share/konsole/Vanka.profile

# Dolphin
chezmoi add ~/.config/dolphinrc

# Системный монитор
chezmoi add ~/.local/share/plasma-systemmonitor/
# chezmoi add ~/.local/share/plasma-systemmonitor/overview.page
# chezmoi add ~/.local/share/plasma-systemmonitor/applications.page
# chezmoi add ~/.local/share/plasma-systemmonitor/processes.page

# Spectacle (скриншоты)
chezmoi add ~/.config/spectaclerc

# Нижний bar на рабочем столе
chezmoi add ~/.config/plasmashellrc

# Раскладки клавиатуры
chezmoi add ~/.config/kxkbrc

chezmoi add ~/.config/plasma-localerc

# Настройки сессий (Не сохранять открытые приложения при включении)
chezmoi add ~/.config/ksmserverrc


cd $(chezmoi source-path)
git add .
git commit -m "Auto add files"
git push


