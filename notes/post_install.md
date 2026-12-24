```sh
# Executar estes comandos APÓS a instalação do OS
# Ajustes finos feitos na conta de usuário e em configuração pós instalação

### Configurar parâmetros do kernel ############################################
# Isto corrige o problema que impede o boot com animação gráfica (Silverblue only)
kargs --delete-if-present=console=tty0 --delete-if-present=console=ttyS0 \
    --append-if-missing=rhgb --append-if-missing=quiet

# Usar Yaru como tema ##########################################################
gsettings set org.gnome.desktop.interface icon-theme 'Yaru'
gsettings set org.gnome.desktop.interface cursor-theme 'Yaru'

# Ajustes gerais ###############################################################
gsettings set org.gnome.desktop.wm.preferences button-layout ':minimize,maximize,close'
gsettings set org.gnome.desktop.interface color-scheme prefer-dark
gsettings set org.gnome.desktop.background picture-uri 'file:///usr/share/backgrounds/caOS/Muralha.jpg'
gsettings set org.gnome.desktop.background picture-uri-dark "file:///usr/share/backgrounds/caOS/Muralha.jpg"

# Desabilitar parte do inferno multicast #######################################
# gvfs starts wsdd, which then opens port *. Pacote não pode ser removido.
gsettings set org.gnome.system.wsdd display-mode 'disabled'

# Já estava desabilitado, mas vou documentar.
gsettings set org.gnome.system.smb display-mode 'disabled'
```

# Outras observações
- Com moduleJail em uso não precisamos nos preocupar muito com módulos legados problemáticos;
  - moduleJail irá bloquear tudo que não for essencial (mas nunca confie demais em uma ferramenta);
- Não executei o script sugerido pelo Mission Center (script pareceu invasivo e funciona sem ele);
- Achei a extensão "Better Tray Icons" mais interessante que appindicator da Canonical.

Como eu já escrevi em outra parte, preciso que o Bluefin forneça mais informações sobre pacotes instalados e seu
conteúdo e/ou função. Assim, eu consigo remover adequadamente pacotes que hoje eu apenas removo parcialmente.

O caso Rygel é emblemático:
- está instalado, o .desktop NÃO é listado, e ninguém é informado da existência do software;
- e é um servidor programado para "dar" pra quem pedir. Curto não!!!
