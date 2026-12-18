# Hardening

Em desenvolvimento e testes.

## Arquivos Adicionados

```txt
/etc/modprobe.d/50-hardening-blacklist.conf           # Bloquear alguns files systems inusuais
/etc/NetworkManager/conf.d/50-mac-randomization.conf  # Randomização de mac no Wi-Fi
/etc/sysctl.d/99-hardening.conf                       # Hardening sysctl no OS
/etc/systemd/resolved.conf.d/50-dot.conf              # DNS com DoT, DNSSEC obrigatório
```

## Arquivos Alterados

```txt
/etc/security/faillock.conf       # Configurar como agir em falhas de login
# --- REVERTIDO
/etc/chrony.conf                  # Usar servidores NTP autenticados (Dakota NÃO USA chrony)
/etc/sudoers                      # Adicionar "Defaults requiretty" sudoers (NÃO suportado)
```

## Outras Alterações

Para corrigir falhas e mitigar riscos, o caOS:

- notifica sobre atualizações e correções de segurança em tempo hábil;
- busca remover todos os programas e serviços desnecessários. **(WIP)**

Aplica restrições na visualização de documentos:

- não gerar imagens `thumbnail` de PDFs, e de alguns outros arquivos "perigosos".

## Tarefas Pós Instalação

- Após o primeiro boot, executar o ModuleJail[^1].

Fazer `hardening` nas permissões de acesso nos flatpaks (ver [flatpak.info](notes/flatpak.info)):

- restringir acesso ao disco e a serviços com perda mínima de funcionalidade;
- desta forma, se um flatpak for comprometido, o acesso ao host está limitado.

### Sugestões

- Coisas que eu adicionei ao meu ambiente e recomendo:

  - ajustar o `firewalld` para usar a zona DROP;
  - bloquear no `firewalld` protocolos que não devem ser usados como HTTP (sem o S), SMTP, ...;
  - ajustar o `littlesnitch` para bloquear baseado nas regras `OISD.nl`, `Hagezi Multi PRO` e
    `Hagezi Threat Intelligence Medium`;
  - configurar app de backup para criar backups (ao menos) semanais;
  - usar a VPN WARP diretamente no NetworkManager (sem instalação do client Cloudflare);
  - desabilitar o WebRTC no Brave Browser
  - usar alguma ferramenta para criar um banco de dados de snapshots do diretório home o que permite acompanhar
    alterações em arquivos;
  - auditar a configuração final da máquina usando:
    - <https://www.ethicalred.io>
    - <https://dnscheck.tools>

[^1]: Este é meu arquivo whitelist.conf usado para configuração no modulejail.

        # VPN em uso
        wireguard

        # Carregado pelo processador
        amd64_edac

        # Logs no nftables
        nf_log_syslog
        nft_log

        # Não necessariamente bom (reavaliar no futuro)
        uhid
        hidp
        nft_compat
