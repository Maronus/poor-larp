# AURA

> **(LEMBRANDO QUE ESTA BUILD FOI TESTADA E FEITA DIRETAMENTE PARA MEU PC "GTX1660 6GB, 16RAM, WIN10, DRIVER 621.57 E XEON E5 2640 V3)**
> **(E CASO TENHA CONFIGURAÇÕES PRONTA NO SETTINGS.INI FORAM FEITAS TOTALMENTE PARA MINHA CONFIGURAÇÃO)**
>
> **(NOTE: THIS BUILD WAS TESTED AND MADE FOR MY PC: GTX 1660 6GB, 16 GB RAM, WIN10, DRIVER 621.57, XEON E5-2640 V3)**
> **(ANY READY-MADE SETTINGS IN SETTINGS.INI WERE MADE ENTIRELY FOR MY CONFIGURATION)**

**AURA** is a fork of [larp](https://github.com/larpcity/larp), the Xbox Series to Windows Direct3D 12 compatibility layer, with additions from other community projects (see Credits). It is made for **NVIDIA GeForce GTX 16 series** cards (DXR tier 1.0, no hardware ray tracing).

**AURA** é um fork do [larp](https://github.com/larpcity/larp), a camada de compatibilidade Xbox Series → Windows Direct3D 12, com complementos de outros projetos da comunidade (veja Créditos). Ele é feito para placas **NVIDIA GeForce GTX série 16** (DXR 1.0, sem ray tracing por hardware).

> AURA contains **no game files, code or assets**. / O AURA **não contém arquivos, código nem conteúdo do jogo**.

---

## English

### What AURA changes

| Area | What it does |
|---|---|
| Software ray tracing | Runs on DXR 1.0 NVIDIA cards: ray walks always miss, and the 64 shaders those drivers refuse (error `0x80070057`) are left out |
| Interior lighting without RT | Ambient light for interiors; a sunlit window no longer floods a room, less indoor haze |
| Frame generation 2x | Generated frames with even pacing: the game's frames leave on an exact 15 fps grid, so each generated frame lands exactly halfway (30 fps on screen) |
| Dynamic detail distance | Object detail distance follows the real frame rate to hold 15 fps |
| Stable FPS over long sessions | On cards under 10 GB, the memory holding the game's render targets is kept on the card, so FPS no longer collapses after 15–90 minutes |
| NVIDIA crash fix | The NVIDIA shader heap is set to 1024 MiB on the first start (prevents `0x887A0005`) |

### Install
1. Download `AURA-v*-windows-FULL.zip` from Releases and extract it.
2. Open `aura.cmd`. The first time it asks for the folder with **`game_scarlett_master.exe`**, asks for administrator once (NVIDIA setting) and downloads the frame generation files. After that, just open `aura.cmd`.
   The same steps also exist on their own: `configure.cmd` (folder with `game_scarlett_master.exe`), `fix-nvidia-crash-ADMIN.cmd` (as administrator) and `get-framegen.cmd`.
3. The first start builds shaders (slow, once).

### Build from source
```
cargo build --release -p larp
```
Copy `target\release\larp.exe` to `AURA\bin\aura.exe`; `distro\AURA` holds the rest of the package.

---

## Português (Brasil)

### O que o AURA muda

| Área | O que faz |
|---|---|
| Ray tracing em software | Roda em placas NVIDIA DXR 1.0: os raios sempre "erram" e os 64 shaders que esses drivers recusam (erro `0x80070057`) ficam de fora |
| Luz de interiores sem RT | Luz ambiente nos interiores; janela ao sol não estoura mais a sala, menos névoa dentro de casa |
| Geração de frames 2x | Frames gerados com ritmo uniforme: os frames do jogo saem numa grade exata de 15 fps, e cada frame gerado cai exatamente no meio (30 fps na tela) |
| Distância de detalhe dinâmica | A distância de detalhe dos objetos acompanha o FPS real para segurar 15 fps |
| FPS estável em sessões longas | Em placas com menos de 10 GB, a memória dos alvos de renderização do jogo fica presa na placa, e o FPS não despenca mais depois de 15–90 minutos |
| Correção de crash NVIDIA | O heap de shaders da NVIDIA vai para 1024 MiB na primeira abertura (evita o `0x887A0005`) |

### Instalação
1. Baixe `AURA-v*-windows-FULL.zip` em Releases e extraia.
2. Abra o `aura.cmd`. Na primeira vez ele pede a pasta onde está o **`game_scarlett_master.exe`**, pede administrador uma vez (ajuste da NVIDIA) e baixa os arquivos de geração de frames. Depois, é só abrir o `aura.cmd`.
   Os mesmos passos também existem separados: `configure.cmd` (pasta do `game_scarlett_master.exe`), `fix-nvidia-crash-ADMIN.cmd` (como administrador) e `get-framegen.cmd`.
3. A primeira abertura compila os shaders (demora, uma vez só).

### Compilar o código
```
cargo build --release -p larp
```
Copie `target\release\larp.exe` para `AURA\bin\aura.exe`; a pasta `distro\AURA` tem o resto do pacote.

---

## Credits / Créditos

AURA is GPL-3.0-or-later, like the projects it is built from. / O AURA é GPL-3.0-ou-posterior, como os projetos de que é feito.

- **[larpcity/larp](https://github.com/larpcity/larp)** — the base (larp 1.3.0) and the render-target residency fix (v1.3.1-rc.2). Upstream README: [`docs/README-larpcity.md`](docs/README-larpcity.md).
- **[Fall3D2/Larp-Fall](https://github.com/Fall3D2/Larp-Fall)** v3.0.0 — ambient lighting without RT and the frame generation integration.
- **MrEikka / [jaxe](https://git.gtahub.st/MrEikka/jaxe)** — origin of the frame generation code.
- **port-gellhorn** — CPU instruction patches and audio decode thread.
- **[ka1qux/clancy-larp](https://github.com/ka1qux/clancy-larp)**, **[skuza-oss/vodka](https://github.com/skuza-oss/vodka)**, **[Androtim/MiniXS](https://github.com/Androtim/MiniXS)**, **[shadder6/SHADDER](https://github.com/shadder6/SHADDER)**, **[SpaYco/OceanDrive](https://oceanport.site/SpaYco/OceanDrive)**, **[gamingwithhomie69/larpcity](https://git.gtahub.st/gamingwithhomie69/larpcity)** — studied for pacing, memory and NVIDIA fixes.

AURA is not affiliated with any of the projects above. / O AURA não tem vínculo com nenhum dos projetos acima.

## License / Licença
[GPL-3.0-or-later](LICENSE).
