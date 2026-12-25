# Hummingbird Mindset

Um dos objetivos deste projeto é aplicar a filosofia por trás da concepção do
[Fedora Hummingbird](https://fedoramagazine.org/fedora-hummingbird-linux-taking-the-hummingbird-model-to-the-full-os/).

Para atestar que esta estratégia é acertada, avalie que a remoção[^danger] de apenas um pacote da imagem final do caOS
reduziu a lista de problemas de segurança em impressionantes 48 itens. Confira:

[![CVEs snap](images/ClosingCVEs-snap.png)](https://github.com/portfolio-2026br/caOS/security/code-scanning)

Existem várias CVEs preocupantes em bibliotecas `go`, as correções já foram publicadas `upstream` mas algum processo
interno do Bluefin impede a atualização imediata. Portanto, pacotes necessários dependentes destas bibliotecas irão
continuar **suceptíveis a falhas corrigidas**.

## Versão Final

Dito isto, a versão final do caOS contém, no final de 2026, cerca de 90 falhas de segurança que **JÁ FORAM CORRIDIDAS**
`upstream`:

![CVEs detectadas](images/ClosingCVEs-bluefinTools.png)

[^danger]:
    Não é meu objetivo ser rude ou deselegante com a equipe Bluefin, mas:

    Dear fellow Bluefin, since the world is a dangerous place:

    - https://linuxiac.com/year-old-backdoor-discovered-in-anacron-packages-shipped-by-debian-ubuntu/

    EVERY installed package needs to be LISTED somewhere in some way.
