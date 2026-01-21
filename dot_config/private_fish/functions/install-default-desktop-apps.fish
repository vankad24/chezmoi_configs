function install-default-desktop-apps -d "Install my favorite desktop apps"
    switch $PACKAGE_MANAGER
        case apt
            # for ubuntu kde
            if not type -q flatpak
                sudo apt install kde-config-flatpak
            end
            if not type -q snap
                sudo apt install snapd
                sudo ln -s /var/lib/snapd/snap /snap
    #             sudo snap install snap-store
            end

            sudo apt install pulseeffects sublime-text waydroid -y

        case pacman
            if not type -q flatpak
                sudo pacman -S flatpak
            end
            if not type -q snap
                sudo pacman -S snapd
                sudo systemctl enable --now snapd.socket
                sudo ln -s /var/lib/snapd/snap /snap
            end


        case '*'
            _error_package_manager_var_not_set
            return 1
    end

    flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

#     flatpak remote-ls flatpak-ru
#     wget https://cdn.flatpak.ru/repo/main/flatpak.ru.gpg
#     flatpak remote-add --system --gpg-import=flatpak.ru.gpg flatpak-ru https://cdn.flatpak.ru/repo/main
#     rm flatpak.ru.gpg*
#     flatpak remote-modify --prio 100 flatpak-ru

    flatpak install flathub com.github.tchx84.Flatseal \
                io.github.giantpinkrobots.flatsweep \
                com.heroicgameslauncher.hgl \
                com.valvesoftware.Steam \
                com.usebottles.bottles \
                com.obsproject.Studio \
                io.github.shiftey.Desktop \
                org.onlyoffice.desktopeditors \
                com.github.PintaProject.Pinta \
                dev.lizardbyte.app.Sunshine \
                com.moonlight_stream.Moonlight \
                ru.yandex.Browser

# com.github.unrud.VideoDownloader \
# to.bnt.sendworm
# io.missioncenter.MissionCenter
# org.kde.kdenlive
# org.prismlauncher.PrismLauncher
# io.github.jeffshee.Hidamari
# org.kde.krita


end

