function install-default-desktop-apps -d "Install my favorite desktop apps"
    echo Если установлен Discover, зайдите в его настройки и установите Flatpak backend, snap
    _confirm_run "Продолжить?" ""
    switch $PACKAGE_MANAGER
        case apt
            # for ubuntu kde
            if not type -q flatpak
                sudo apt install kde-config-flatpak -y
            end
#             if not type -q snap
#                 sudo apt install snapd -y
#                 sudo ln -s /var/lib/snapd/snap /snap
#     #             sudo snap install snap-store
#             end

            sudo apt install steam-devices -y

            curl -s https://repo.waydro.id | sudo bash
            sudo apt install pulseeffects waydroid -y
            # todo steam, vlc

        case pacman
            if not type -q flatpak
                sudo pacman -S flatpak
            end
#             if not type -q snap
#                 sudo pacman -S snapd
#                 sudo systemctl enable --now snapd.socket
#                 sudo ln -s /var/lib/snapd/snap /snap
#             end


        case '*'
            _error_package_manager_var_not_set
            return 1
    end

    flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

    # Включить доступ к папкам
#     flatpak override --user --filesystem=~/.icons:ro
#     flatpak override --user --filesystem=~/.local/share/icons:ro
    flatpak override --user --filesystem=home


#     flatpak remote-ls flatpak-ru
#     wget https://cdn.flatpak.ru/repo/main/flatpak.ru.gpg
#     flatpak remote-add --system --gpg-import=flatpak.ru.gpg flatpak-ru https://cdn.flatpak.ru/repo/main
#     rm flatpak.ru.gpg*
#     flatpak remote-modify --prio 100 flatpak-ru

    flatpak install flathub -y --or-update \
                com.github.tchx84.Flatseal \
                io.github.giantpinkrobots.flatsweep \
                io.github.flattool.Warehouse \
#                 com.heroicgameslauncher.hgl \
                com.usebottles.bottles \
                com.obsproject.Studio \
                io.github.shiftey.Desktop \
                com.wps.Office \
                com.github.PintaProject.Pinta \
                dev.lizardbyte.app.Sunshine \
                com.moonlight_stream.Moonlight \
                ru.yandex.Browser

#                 com.valvesoftware.Steam \
# com.github.unrud.VideoDownloader \
# to.bnt.sendworm
# io.missioncenter.MissionCenter
# org.kde.kdenlive
# org.prismlauncher.PrismLauncher
# io.github.jeffshee.Hidamari
# org.kde.krita

#     flatpak override --user --filesystem=home ru.yandex.Browser

end

