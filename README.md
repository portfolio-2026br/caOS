# caOS

Distribuição Linux de uso pessoal baseada no **Universal Blue**.

O `caOS` é uma imagem de contêiner OCI inicializável criada no GitHub a partir do Fedora Silverblue, disponível em
`ghcr.io` e implantada com o `rpm-ostree`.

Usar imagens OCI oferece versatilidade ao nos permitir configurar o sistema de acordo com necessidades específicas,
mantendo, ao mesmo tempo, um ambiente estável. Ao usar _hardening_ e configurações _default_ auditadas é possível criar
um sistema mais limpo, seguro e personalizado.

No futuro seria interessante basear a distro no
[Fedora Hummingbird](https://fedoramagazine.org/fedora-hummingbird-linux-taking-the-hummingbird-model-to-the-full-os/).

## Casos de Uso

Além do uso em computadores pessoais por usuários preocupados com a segurança e a privacidade, é possível:

- utilizar em laboratórios de informática de instituições de ensino;
- criar versões derivadas para utilizações específicas, tais como centrais de atendimento, sistemas de ponto de venda,
  atendentes em clínicas de saúde e postos de saúde (SUS):
  - locais onde a personalização, a segurança, a resistência, a baixa manutenção e a durabilidade são essenciais.

## Situação Atual

As images OCI produzidas por este repositório são listadas em:
<https://github.com/portfolio-2026br/caOS/pkgs/container/caos>.

### Comissionado e Funcionando

O caOS está sendo usado diariamente em um notebook Acer:

<div id="Tela do OS" align="center">

![Kernel](images/Kernel.png)

![Sistema Funcionando](images/Info.png)

</div>

### Assinado Digitalmente

As imagens são assinadas digitalmente e a assinatura é reconhecida pelo sistema:

<div id="Assinado Digitalmente" align="center">

![Assinado Digitalmente](images/Sign.png)

</div>

### Segurança By Design

Um sistema operacional que vem com `brave-origin` e `littesnitch` pré-instalados de fábrica, com DNS seguro via filtro
de malware e DoT:

<div id="Seguro" align="center">

![Ambiente Seguro](images/Seguro.png)

</div>

### Personalizável

E que pode ser expandido usando flatpaks ou a Toolbox:

<div id="Packet Tracer" align="center">

![Executando o Packet Tracer](images/PacketTracer.png)

</div>

_Nota_: o Packet Tracer é um programa proprietário suportado em pouquíssimas distribuições Linux. Aqui está sendo
executado em Ubuntu 24.04 em uma Toolbox.

## Para migrar para o caOS

A partir de uma máquina com uma versão atômica do Fedora instalada:

- Primeiro, faça o _rebase_ para a imagem não assinada, a fim de instalar as chaves de assinatura e as políticas
  corretas:

  ```shell
  sudo bootc switch ghcr.io/portfolio-2026br/caos
  ```

- Reinicie o computador para realizar o _rebase_:

  ```shell
  systemctl reboot
  ```

- Faça _rebase_ para a imagem assinada:

  ```shell
  sudo bootc switch --enforce-container-sigpolicy ghcr.io/portfolio-2026br/caos
  ```

- Reinicie novamente o computador para concluir a instalação:

  ```shell
  systemctl reboot
  ```

### Atualização do OS

Por segurança, eu desabilitei as atualizações automáticas. Para atualizar o OS, execute:

- `sudo bootc upgrade`.[^1]

Para verificar se existem atualizações disponíveis, execute:

- `sudo bootc upgrade --check`.[^1]

## Verificação

As imagens são assinadas com o Sigstore `cosign`. Você pode verificar a assinatura baixando o arquivo `cosign.pub` deste
repositório e executando o seguinte comando:

```shell
cosign verify --key cosign.pub ghcr.io/portfolio-2026br/caos
```

## Próximos Passos

- Copiar hardening da distro `secureblue`;

### Pontos a Melhorar

- Com o uso de contêiner OCI inicializável e somente leitura como mecanismo de instalação do sistema operacional:
  - as atualizações custumam ser maiores que ao usar a estratégia de atualização pontual de pacotes;
  - **PERDE-SE** as notas sobre o quê está sendo atualizado e o porquê.
- Muitos pacotes são instalados DESNECESSARIAMENTE, e dado os pacotes dependentes[^2], não podem ser removidos:
  - As distribuições tem agido de forma irresponsável e incluído tudo nas releases;
  - Talvez este problema seja resolvido na futura versão do Fedora Hummingbird.
- O driver `ath10k_pci` foi compilado pelo Fedora com suporte habilitado ao `debugfs` (o que é opcional). Eu desabilitei
  o `debugfs` no kernel, desde então o WiFi parou de funcionar:
  - Ou o driver PRECISA ser compilado com `debugfs` (então, NÃO é opcional);
  - Ou o Fedora NÃO deveria incluir na versão final sofware demo compilado com flags de teste.

[^1]:
    Este comando não funciona se pacotes `layered` existirem. Pacotes `layered` são RPMs adicionados à imagem base do
    sistema com rpm-ostree, em vez de fazerem parte da imagem original.

[^2]:
    Veja exemplos nos arquivos `remove-google_noto.yml` e `remove-metodo_entrada.yml`.
