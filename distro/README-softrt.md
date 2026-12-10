# larp soft RT para GTX 1660 (DXR tier 1.0)

Build do larp 1.3.0 ajustada para GTX 1660 6 GB + Xeon E5-2640 v3 (Intel), Windows 10, driver NVIDIA 621.57.

## O que muda em relação ao larp 1.3.0
- **Ray tracing em software** (`LARP_SOFT_RT=1`, `LARP_SOFT_RT_MISS=1`): os raios sempre "erram"; os 64 shaders de substituição com `.views` (recusados em DXR 1.0, erro 0x80070057) ficam de fora (`bin/shader-replace-softrt`).
- **Luz de interiores sem RT**: GI ambiente do Larp-Fall v3 (GPL-3), em `crates/larp-gpu/src/ambient_rdna1.rs`.
- **CPU Intel**: instruções AMD Zen 2 (SSE4a, clzero, monitorx/mwaitx) trocadas por x86 comum na primeira falha (port-gellhorn, GPL-3), em `crates/larp-loader/src/console_insn.rs`.
- **XeSS FG 2x** (Larp-Fall / MrEikka jaxe, GPL-3), em `crates/larp-gpu/src/xefg.rs`. Precisa de `libxess_fg.dll` e `libxell.dll` do XeSS SDK 3.0.2 da Intel em `bin/xess` (não incluídas: licença da Intel).
- **LOD dinâmico** (`LARP_DYN_LOD=15,19,0.25,0.75`): a distância de detalhe segue o FPS real, em `crates/larp-hle/src/settings.rs`.
- **Correção do colapso de FPS em placas < 10 GB** (larpcity 1.3.1-rc.2): o heap do alias pool fica em prioridade HIGH de residência, em `crates/larp-gpu/src/poolheap.rs`.

## Instalação
1. `cargo build --release -p larp` e copie `target/release/larp.exe` para `Larp/bin/larp-softrt.exe`.
2. Copie o conteúdo de `distro/Larp/` por cima da pasta `Larp` do larp 1.3.0.
3. Rode uma vez `corrigir-crash-nvidia-ADMIN.cmd` como administrador (heap de shaders NVIDIA em 1024 MiB).
4. Jogue pelo `series-s-softrt.cmd`.

Não inclui arquivos do jogo, saves, DLLs da NVIDIA/AMD/Intel nem o cache de shaders.
