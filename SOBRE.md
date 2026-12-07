# Sobre o caOS

O `caOS` é uma imagem de contêiner OCI inicializável criada no GitHub a partir do Fedora Silverblue, disponível em
`ghcr.io` e implantada com o `rpm-ostree`.

Usar imagens OCI oferece versatilidade ao nos permitir configurar o sistema de acordo com necessidades específicas,
mantendo, ao mesmo tempo, um ambiente estável. Ao usar _hardening_ e configurações _default_ auditadas é possível criar
um sistema mais limpo, seguro e personalizado.

## Casos de Uso

Além do uso em computadores pessoais por usuários preocupados com a segurança e a privacidade, é possível criar novas
distribuções para:

- utilizar em laboratórios de informática de instituições de ensino;
- criar versões para utilização específica, tais como: centrais de atendimento, sistemas de ponto de venda, atendentes
  em clínicas de saúde e postos de saúde (SUS);
  - locais onde a personalização, a segurança, a resistência, a baixa manutenção e a durabilidade são essenciais.

## Atualização do OS

Por segurança, eu desabilitei as atualizações automáticas. Para atualizar o OS, execute:

- `sudo bootc upgrade`.[^1]

Para verificar se existem atualizações disponíveis, execute:

- `sudo bootc upgrade --check`.[^1]

## Verificação da Assinatura

As imagens são assinadas com o Sigstore `cosign`. Você pode verificar a assinatura baixando o arquivo `cosign.pub` deste
repositório e executando o seguinte comando:

```shell
cosign verify --key cosign.pub ghcr.io/portfolio-2026br/caos
```

## Próximos Passos

- Copiar hardening da distro `secureblue`;

No futuro seria interessante basear a distro no
[Fedora Hummingbird](https://fedoramagazine.org/fedora-hummingbird-linux-taking-the-hummingbird-model-to-the-full-os/).

## Pontos a Melhorar

> [!IMPORTANT]
>
> Diminuir o tamanho das atualizações;\
> As distros mais parecem a garagem de um acumulador; obter uma imagem base limpa é essencial.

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
