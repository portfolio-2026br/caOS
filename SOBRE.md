# Sobre o caOS

O `caOS` é uma imagem de contêiner OCI inicializável. O build ocorre no GitHub tendo como base o Bluefin Dakota[^1], a
imagem fica disponível em [ghcr.io](https://github.com/portfolio-2026br/caOS/pkgs/container/caos) e é implantada com o
[bootc](https://bootc.dev/).

Usar imagens OCI oferece versatilidade ao permitir configurar o sistema de acordo com necessidades específicas,
mantendo, ao mesmo tempo, um ambiente estável. Ao usar _hardening_ e configurações _default_ auditadas é possível criar
um sistema mais limpo, seguro e personalizado.

Meu objetivo com caOS é reduzir ao máximo a superfície de ataque. E, então, aceitar os riscos remanecentes. Portanto, a
regra que PRECISA ser atingida é: desinstalar qualquer aplicação ou serviço não utilizado.

<div id="header" align="center">
</div>

## Índice

1. [Casos de Uso](#casos-de-uso)
2. [Pontos a Melhorar](#pontos-a-melhorar)
3. [Atualização do OS](#atualização-do-os)
4. [Verificação da Assinatura](#verificação-da-assinatura)
5. [Próximos Passos](#próximos-passos)

## Casos de Uso

Computadores pessoais de usuários preocupados com a segurança e a privacidade. Além disto, é possível criar novas
distribuções para:

- Utilização específica, tais como:
  - laboratórios de informática de instituições de ensino;
  - centrais de atendimento, sistemas de ponto de venda, atendentes em clínicas de saúde;
  - estações de trabalho em instituições públicas como secretaria escolar e postos de saúde do SUS;

Locais onde a personalização, a segurança, a resistência, a baixa manutenção e a durabilidade são essenciais.

<p align="right">(<a href="#header">voltar ao topo</a>)</p>

## Pontos a Melhorar

> [!IMPORTANT]
>
> - Oferecer algo como `notas da release` nas atualizações;
> - Obter uma imagem base limpa para criar a distro.

Desenvolvimento:

- Com o uso de contêiner OCI inicializável como mecanismo de instalação do sistema operacional:
  - **PERDE-SE** as notas sobre o quê está sendo atualizado e o porquê.
- Muitos pacotes DESNECESSÁRIOS instalados, e devido a dependências estranhas, não podem ser removidos:
  - As distribuições tem agido de forma irresponsável e incluído tudo nas releases;
  - As distribuições mais parecem a garagem de um acumulador: traz, põe e esquece;
  - Talvez este problema seja resolvido na futura versão do Fedora Hummingbird;
  - No curto prazo preciso de ferramenta `ujust remove <pacote>` para usar durante o build:
    - A lista de pacote que PRECISAM ser removidos é grande.[^bloated]
- O driver `ath10k_pci` foi compilado pelo Fedora com suporte habilitado ao `debugfs` (o que é opcional). Eu desabilitei
  o `debugfs` no kernel, desde então o Wi-Fi parou de funcionar:
  - Ou o driver PRECISA ser compilado com `debugfs` (então, NÃO é opcional);
  - Ou o Fedora NÃO deveria incluir na versão final sofware demo compilado com flags de teste.

<p align="right">(<a href="#header">voltar ao topo</a>)</p>

## Atualização do OS

O modelo baseado em imagens garante que as atualizações sejam atômicas, reversíveis e verificáveis. Cada atualização
baixa uma imagem de contêiner completa, em vez de aplicar atualizações individuais de pacotes. As atualizações são
aplicadas em um esquema A/B, o que permite uma reversão fácil em caso de problemas.

Decidi usar o [Control Center](images/UpdateNotification.png) para gerenciar atualizações. Desta forma, as atualizações
podem ocorrer ou não de forma automática, de acordo com a necessidade ou preferência do usuário.

Para verificar se existem atualizações disponíveis, execute:

- `sudo bootc upgrade --check`.[^2]

<p align="right">(<a href="#header">voltar ao topo</a>)</p>

## Verificação da Assinatura

As imagens são assinadas com o Sigstore `cosign`. Você pode verificar a assinatura baixando o arquivo `cosign.pub` deste
repositório e executando o seguinte comando:

```shell
cosign verify --key cosign.pub ghcr.io/portfolio-2026br/caos
```

<p align="right">(<a href="#header">voltar ao topo</a>)</p>

## Próximos Passos

- Copiar hardening da distro `secureblue`;

No futuro seria interessante basear a distro no
[Fedora Hummingbird](https://fedoramagazine.org/fedora-hummingbird-linux-taking-the-hummingbird-model-to-the-full-os/).

[^1]:
    Distribuição moderna que reconhece e funciona com meu TPM. Tanto o instalador do Ubuntu quanto o do Fedora não
    reconheceram meu hardware TPM.

[^2]:
    Este comando não funciona se pacotes `layered` existirem. Pacotes `layered` são RPMs adicionados à imagem base do
    sistema com rpm-ostree, em vez de fazerem parte da imagem original.

[^bloated]:
    A lista de ocorrências de segurança no Dakota é três vezes maior que a de ocorrências no Silverblue. Infelizmente, a
    distro vem com muita coisa desnecessária pré-instalada:

    - `toolbox` e `distrobox` (apenas um deles é necessário);
    - `snap`, `flatpak` e `homebrew` (só um é suficiente);
    - `samba`;
    - ...
