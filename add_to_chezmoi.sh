#!/bin/bash


#fish
chezmoi add ~/.config/fish/config.fish

chezmoi add ~/.config/fish/myfiles/

chezmoi add ~/.config/fish/completions/
chezmoi forget ~/.config/fish/completions/fisher.fish

chezmoi add ~/.config/fish/functions/
chezmoi forget ~/.config/fish/functions/fisher.fish



cd $(chezmoi source-path)
git add .
git commit -m "Auto add files"
git push


