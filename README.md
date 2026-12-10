# AURA

**AURA** is a fork of [larp](https://github.com/larpcity/larp) (LarpCity, GPL-3.0-or-later), the Xbox Series to Windows Direct3D 12 compatibility layer, built for **GPUs without hardware ray tracing support at DXR tier 1.1**, such as the **NVIDIA GeForce GTX 16 series** (DXR tier 1.0), and for **Intel CPUs**. It adds software ray tracing, ambient lighting for interiors, frame generation pacing and stability work on top of larp 1.3.0, together with pieces taken from other community forks (credited below).

**AURA** é um fork do [larp](https://github.com/larpcity/larp) (LarpCity, GPL-3.0-ou-posterior), a camada de compatibilidade Xbox Series → Windows Direct3D 12, feito para **placas sem ray tracing por hardware no nível DXR 1.1**, como a **NVIDIA GeForce GTX série 16** (DXR 1.0), e para **processadores Intel**. Em cima do larp 1.3.0 ele adiciona ray tracing em software, luz ambiente nos interiores, ritmo de geração de frames e estabilidade, junto com peças de outros forks da comunidade (créditos abaixo).

> AURA contains **no game files, code or assets**. You need your own legally obtained copy of the game.
> O AURA **não contém arquivos, código nem conteúdo do jogo**. É preciso ter a sua própria cópia legal do jogo.

---

## English

### What AURA changes

| Area | What it does | Switch |
|---|---|---|
| Software ray tracing | Ray walks always miss; the 64 replacement shaders that DXR 1.0 drivers refuse (`.views`, error `0x80070057`) are left out | `LARP_SOFT_RT=1`, `LARP_SOFT_RT_MISS=1` |
| Interior lighting without RT | Screen-space ambient GI, volumetric air clamp and missed-reflection clamp; a sunlit window no longer floods a room | `LARP_RDNA1_AMBIENT*` |
| Intel CPUs | AMD Zen 2 instructions the title uses (SSE4a `extrq`/`insertq`, `clzero`, `monitorx`/`mwaitx`) are patched to plain x86 at their first fault | `LARP_SSE4A_PATCH`, `LARP_CLZERO_PATCH`, `LARP_MWAITX_PATCH` |
| XeSS frame generation | Intel XeSS FG 2x on NVIDIA/AMD cards with Shader Model 6.4 | `LARP_XESS_FG=2`, `LARP_XESS_PATH` |
| Frame pacing | The title's presents leave on an even grid, so generated frames land exactly halfway | `LARP_PACE_FPS=15` |
| Dynamic detail distance | The world LOD scale follows the real frame rate to hold the target | `LARP_DYN_LOD=low,high,min,max` |
| FPS collapse fix (< 10 GB cards) | The alias pool heap (render targets, depth) stays at HIGH residency priority | `LARP_RESIDENCY_ALIAS_POOL` (on) |
| Threads | Frame thread priority, audio decode thread, short wait spins | `LARP_FRAME_THREAD_PRIORITY`, `LARP_AUDIO_DECODE_THREAD`, `LARP_WAIT_SPIN_US` |

### Tested on
GeForce GTX 1660 6 GB (driver 621.57), Xeon E5-2640 v3, 16 GB RAM, Windows 10 22H2: 1280x720, FSR performance, about 15 real frames a second, 30 shown with XeSS FG.

### Install (release zip)
1. Download `AURA-v*-windows-FULL.zip` from Releases and extract it, for example to `D:\Games`.
2. Run `configure.cmd` and pick the game's folder.
3. Once, right click `fix-nvidia-crash-ADMIN.cmd` → *Run as administrator* (NVIDIA shader heap at 1024 MiB; prevents `0x887A0005`).
4. Optional, for XeSS FG: run `get-xess.cmd` (downloads `libxess_fg.dll` and `libxell.dll` from Intel's GitHub and checks their SHA-256). Without them, MVFG frame generation from the F10 menu is used.
5. Start `aura.cmd`. The first start translates and builds shaders (slow, once).

### Build from source
```
cargo build --release -p larp
```
Copy `target\release\larp.exe` to `AURA\bin\aura.exe`. `distro\AURA` holds the launcher files of the package.

---

## Português (Brasil)

### O que o AURA muda

| Área | O que faz | Chave |
|---|---|---|
| Ray tracing em software | Os raios sempre "erram"; os 64 shaders de substituição que drivers DXR 1.0 recusam (`.views`, erro `0x80070057`) ficam de fora | `LARP_SOFT_RT=1`, `LARP_SOFT_RT_MISS=1` |
| Luz de interiores sem RT | GI ambiente em espaço de tela, limite da névoa volumétrica e dos reflexos; janela ensolarada não estoura mais a sala | `LARP_RDNA1_AMBIENT*` |
| CPUs Intel | Instruções AMD Zen 2 do jogo (SSE4a `extrq`/`insertq`, `clzero`, `monitorx`/`mwaitx`) viram x86 comum na primeira falha | `LARP_SSE4A_PATCH`, `LARP_CLZERO_PATCH`, `LARP_MWAITX_PATCH` |
| Geração de frames XeSS | Intel XeSS FG 2x em placas NVIDIA/AMD com Shader Model 6.4 | `LARP_XESS_FG=2`, `LARP_XESS_PATH` |
| Ritmo de frames | Os frames do jogo saem numa grade fixa, então o frame gerado cai exatamente no meio | `LARP_PACE_FPS=15` |
| Distância de detalhe dinâmica | A escala de LOD do mundo acompanha o FPS real para segurar a meta | `LARP_DYN_LOD=baixo,alto,min,max` |
| Correção do colapso de FPS (placas < 10 GB) | O heap do alias pool (alvos de renderização, profundidade) fica em prioridade HIGH de residência | `LARP_RESIDENCY_ALIAS_POOL` (ligado) |
| Threads | Prioridade da thread de frame, decodificação de áudio em thread própria, espera curta ativa | `LARP_FRAME_THREAD_PRIORITY`, `LARP_AUDIO_DECODE_THREAD`, `LARP_WAIT_SPIN_US` |

### Testado em
GeForce GTX 1660 6 GB (driver 621.57), Xeon E5-2640 v3, 16 GB RAM, Windows 10 22H2: 1280x720, FSR desempenho, cerca de 15 frames reais por segundo, 30 mostrados com XeSS FG.

### Instalação (zip da release)
1. Baixe `AURA-v*-windows-FULL.zip` em Releases e extraia, por exemplo em `D:\Jogos`.
2. Rode `configure.cmd` e escolha a pasta de onde está seu .exe
3. Uma vez: botão direito em `fix-nvidia-crash-ADMIN.cmd` → *Executar como administrador* (heap de shaders NVIDIA em 1024 MiB; evita o `0x887A0005`).
4. Opcional, para o XeSS FG: rode `get-xess.cmd` (baixa `libxess_fg.dll` e `libxell.dll` do GitHub da Intel e confere o SHA-256). Sem elas, vale a geração de frames MVFG do menu F10.
5. Abra o `aura.cmd`. A primeira abertura traduz e compila os shaders (demora, uma vez só).

### Compilar o código
```
cargo build --release -p larp
```
Copie `target\release\larp.exe` para `AURA\bin\aura.exe`. A pasta `distro\AURA` tem os arquivos do launcher do pacote.

---

## Credits / Créditos

AURA is GPL-3.0-or-later, like everything it is built from. / O AURA é GPL-3.0-ou-posterior, como tudo de que ele é feito.

- **[larpcity/larp](https://github.com/larpcity/larp)** (LarpCity) — the base: larp 1.3.0, and the alias-pool residency fix described in v1.3.1-rc.2 (#3789, #3949, #4341, #4651). Upstream README: [`docs/README-larpcity.md`](docs/README-larpcity.md).
- **[Fall3D2/Larp-Fall](https://github.com/Fall3D2/Larp-Fall)** v3.0.0 — ambient GI for pre-RDNA 2 / DXR 1.0 GPUs (`ambient_rdna1.rs`) and the XeSS FG integration (`xefg.rs`).
- **MrEikka / [jaxe](https://git.gtahub.st/MrEikka/jaxe)** — origin of the XeSS frame generation code.
- **port-gellhorn** — Intel CPU instruction patches (`console_insn.rs`), audio decode thread.
- **[ka1qux/clancy-larp](https://github.com/ka1qux/clancy-larp)** — reference for XeSS SDK files and hashes.
- **[skuza-oss/vodka](https://github.com/skuza-oss/vodka)**, **[Androtim/MiniXS](https://github.com/Androtim/MiniXS)**, **[shadder6/SHADDER](https://github.com/shadder6/SHADDER)**, **[SpaYco/OceanDrive](https://oceanport.site/SpaYco/OceanDrive)**, **[gamingwithhomie69/larpcity](https://git.gtahub.st/gamingwithhomie69/larpcity)** — studied for frame pacing, VRAM and NVIDIA fixes.
- **Intel XeSS SDK** — `libxess_fg.dll`, `libxell.dll` are Intel's and are downloaded from Intel, not redistributed here.

AURA is not affiliated with LarpCity or with any of the projects above. / O AURA não tem vínculo com o LarpCity nem com os projetos acima.

## License / Licença
[GPL-3.0-or-later](LICENSE).
