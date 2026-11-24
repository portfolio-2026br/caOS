# caOS

Esta é minha distro Linux de uso pessoal baseada no **Universal Blue**. Ao usar _hardening_ e configurações _default_
auditadas é possível criar um sistema mais limpo, seguro e personalizado.

O caOS é o Fedora distribuído como imagem de contêiner.
`caOS` é uma imagem OCI inicializável criada no GitHub a partir do Fedora Silverblue, disponível no `ghcr.io` e
implantada com o `rpm-ostree`.

Este sistema operacional é extremamente versátil graças à utilização de imagens OCI. As imagens OCI nos permitem
configurar o sistema de acordo com as necessidades específicas, mantendo, ao mesmo tempo, um ambiente estável.

No futuro seria interessante basear a distro no
[Fedora Hummingbird](https://fedoramagazine.org/fedora-hummingbird-linux-taking-the-hummingbird-model-to-the-full-os/).

Como o projeto [ublue-os/image-template](https://github.com/ublue-os/image-template) não suporta uma política rigorosa
de assinatura de _bootc_ (strict bootc signature policy), eu migrei o _build_ para o projeto **BlueBuild**.

## Situação Atual

As images OCI produzidas por este repositório são listadas em:
<https://github.com/portfolio-2026br/caOS/pkgs/container/caos>.

O "novo" sistema operacional funciona adequadamente:

<div id="Tela do OS" align="center">

![Sistema Funcionando](images/Info.png)

</div>

As imagens são assinadas digitalmente e a assinatura é reconhecida pelo sistema:

<div id="Assinado Digitalmente" align="center">

![Assinado Digitalmente](images/Sign.png)

</div>

Um sistema operacional que vem com `brave-origin` e `littesnitch` pré-instalados de fábrica, com DNS seguro via filtro
de malware e DoT.

<div id="Seguro" align="center">

![Ambiente Seguro](images/Seguro.png)

</div>

## Para migrar para meu OS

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

- `rpm-ostree upgrade`.
- Ou `sudo bootc upgrade`.

Para verificar se existem atualizações disponíveis, execute:

- `rpm-ostree upgrade --check`;
- Ou `sudo bootc upgrade --check`. Não funciona se existirem pacotes `layered`.

## Verificação

As imagens são assinadas com o Sigstore `cosign`. Você pode verificar a assinatura baixando o arquivo `cosign.pub` deste
repositório e executando o seguinte comando:

```shell
cosign verify --key cosign.pub ghcr.io/portfolio-2026br/caos
```

## Próximos Passos

- Copiar hardening da distro `secureblue`;
