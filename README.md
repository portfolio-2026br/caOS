# caOS

Distribuição Linux de uso pessoal baseada no **Universal Blue**.

<div id="header" align="center">

[![CodeQL](https://github.com/portfolio-2026br/caOS/actions/workflows/github-code-scanning/codeql/badge.svg)](https://github.com/portfolio-2026br/caOS/actions/workflows/github-code-scanning/codeql)
[![Semgrep QA](https://github.com/portfolio-2026br/caOS/actions/workflows/semprep.yml/badge.svg)](https://github.com/portfolio-2026br/caOS/actions/workflows/semprep.yml)
[![Zizmore QA](https://github.com/portfolio-2026br/caOS/actions/workflows/zizmore.yml/badge.svg?label=CI)](https://github.com/portfolio-2026br/caOS/actions/workflows/zizmore.yml)
[![BlueBuild](https://github.com/portfolio-2026br/caOS/actions/workflows/build.yml/badge.svg)](https://github.com/portfolio-2026br/caOS/actions/workflows/build.yml)

</div>

## Índice

<img align="right" src="images/uBlue.png" width="156" height="156" alt="Universal Blue logo">

1. [Situação Atual](#situação-atual)
   1. [Comissionado e Funcionando](#comissionado-e-funcionando)
   2. [Assinado Digitalmente](#assinado-digitalmente)
   3. [Segurança By Design](#segurança-by-design)
   4. [Extensível e Personalizável](#extensível-e-personalizável)
   5. [CVEs Ativas](#cves-ativas)
2. [Para migrar para o caOS](#para-migrar-para-o-caos)
3. [Hardening](HARDENING.md)
4. [Mais Informações](SOBRE.md)

## Situação Atual

As images OCI produzidas por este repositório são listadas em:
<https://github.com/portfolio-2026br/caOS/pkgs/container/caos>.

### Comissionado e Funcionando

O caOS está sendo usado diariamente em um notebook Acer:

<div id="Tela do OS" align="center">

![Kernel](images/Kernel.png)

![Sistema Funcionando](images/Info.png)

</div>

<p align="right">(<a href="#header">voltar ao topo</a>)</p>

### Assinado Digitalmente

As imagens são assinadas digitalmente e a assinatura é reconhecida pelo sistema:

<div id="Assinado Digitalmente" align="center">

![Assinado Digitalmente](images/Sign.png)

</div>

<p align="right">(<a href="#header">voltar ao topo</a>)</p>

### Segurança By Design

Um sistema operacional que vem com `brave-origin` e `littesnitch` pré-instalados de fábrica, com DNS seguro via filtro
de malware e DoT.

O `littesnitch` é um aplicativo de segurança da Web que filtra solicitações para a internet e usa a listas de bloqueio
para impedir que endpoints acessem sites mal-intencionados:

<div id="Seguro" align="center">

![Ambiente Seguro](images/Seguro.png)

</div>

<p align="right">(<a href="#header">voltar ao topo</a>)</p>

### Extensível e Personalizável

E que pode ser expandido usando flatpaks ou a Toolbox:

<div id="Packet Tracer" align="center">

![Executando o Packet Tracer](images/PacketTracer.png)

</div>

_Nota_: o Packet Tracer é um programa proprietário suportado em pouquíssimas distribuições Linux. Aqui está sendo
executado em Ubuntu 24.04 em uma Toolbox.

<p align="right">(<a href="#header">voltar ao topo</a>)</p>

### CVEs Ativas

A lista de CVEs ativas no Silverblue é enorme e perturbadora. Portanto, há a necessidade e urgência de
[limpar o caOS](HUMMINBIRD.md):

<div id="CVEs" align="center">

[![CVEs detectadas](images/CVE.png)](https://github.com/portfolio-2026br/caOS/security/code-scanning)

</div>

A lista de ocorrências de segurança no Dakota é três vezes maior que a de ocorrências no Silverblue. Limpar, limpar,
limpar.

<p align="right">(<a href="#header">voltar ao topo</a>)</p>

## Para migrar para o caOS

A partir de uma máquina com uma versão do Bluefin Dakota instalada:

- Primeiro, faça o _rebase_ para a imagem não assinada, a fim de instalar as chaves de assinatura e as políticas
  corretas:

  ```shell
  sudo bootc switch ghcr.io/portfolio-2026br/caos
  ```

- Reinicie o computador para realizar o _rebase_:

  ```shell
  systemctl reboot
  ```

- Faça _rebase_ para a imagem assinada (esperar nova versão, ocorreu erro ao usar a mesma versão):

  ```shell
  sudo bootc switch --enforce-container-sigpolicy ghcr.io/portfolio-2026br/caos
  ```

- Reinicie novamente o computador para concluir a instalação:

  ```shell
  systemctl reboot
  ```

<p align="right">(<a href="#header">voltar ao topo</a>)</p>
