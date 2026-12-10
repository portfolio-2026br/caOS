# Hardening

Em desenvolvimento e testes.

## Arquivos Adicionados

```txt
/etc/modprobe.d/50-hardening-blacklist.conf           # Bloquear alguns files systems inusuais
/etc/NetworkManager/conf.d/50-mac-randomization.conf  # Randomização de mac no Wifi
/etc/sysctl.d/99-hardening.conf                       # Hardening sysctl no OS
/etc/systemd/resolved.conf.d/50-dot.conf              # DNS com DoT, DNSSEC obrigatório
```

## Arquivos Alterados

```txt
/etc/chrony.conf                                      # Usar servidores NTP autenticados
/etc/dnf/dnf.conf                                     # Forçar o uso de gpgcheck para pacotes
/etc/security/faillock.conf                           # Configurar como agir em falhas de login
/etc/sudoers                                          # Adicionar "Defaults requiretty" para sudoers
```

## Outras Alterações

Para corrigir falhas e mitigar riscos, o caOS:

- notifica sobre atualizações e correções de segurança em tempo hábil;
- busca remover todos os programas e serviços desnecessários.

Aplicar restrições na visualização de documentos:

- não gerar imagens `thumbnail` de PDFs, e de alguns outros arquivos "perigosos".

Fazer `hardening` nas permissões de acesso nos flatpaks:

- restringir acesso ao disco e a serviços com perda mínima de funcionalidade;
- desta forma, se um flatpak for comprometido, o acesso ao host está limitado.

## Tarefas Pós Instalação

- Após o primeiro boot, executar o ModuleJail[^1].

[^1]: Este é meu arquivo whitelist.conf usado para configuração no modulejail.

```txt
# VPN em uso
wireguard

# Carregado pelo meu processador AMD
amd64_edac

# Logs no nftables
nf_log_syslog
nft_log
```
