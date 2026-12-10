# AURA RX 580 (EXPERIMENTAL)

(LEMBRANDO QUE ESTA BUILD FOI TESTADA E FEITA DIRETAMENTE PARA MEU PC "GTX1660 6GB, 16RAM, WIN10, DRIVER 621.57 E XEON E5 2640 V3)
(E CASO TENHA CONFIGURAÇÕES PRONTA NO SETTINGS.INI FORAM FEITAS TOTALMENTE PARA MINHA CONFIGURAÇÃO)

> ⚠️ **(EXPERIMENTAL) RELEASE PARA AMD RX 580 / RX 570.** É apenas um experimento para tentar rodar o AURA nessas placas, que não têm mesh shaders nem enhanced barriers (por isso o AURA normal e o AURA AMD não abrem nelas). Pode não abrir, travar o driver de vídeo ou ter problemas gráficos.

Este branch é o **código-fonte** da build AURA RX 580: o runtime Old Wolf / VIctory com o ritmo de frames e a distância de detalhe dinâmica do AURA. O jogo para baixar está na aba **Releases** (`AURA RX 580 v1.0.0 (EXPERIMENTAL)`).

## Requisitos
- AMD RX 580 / RX 570 8 GB, driver atualizado.
- **RAM: 32 GB recomendado** (o jogo usa 20-23 GB). Com 16 GB: arquivo de paginação ligado num SSD, fixo em **24 GB ou mais**.
- Windows 10/11 64-bit. Não execute como administrador.
- Seus próprios arquivos do jogo (pasta com `game_scarlett_master.exe`). Nenhum arquivo do jogo vem incluso.

## Instalação
1. Extraia o zip inteiro.
2. `configure.cmd`: digite o caminho da pasta com o `game_scarlett_master.exe`.
3. `aura.cmd` abre o jogo (a primeira abertura prepara os shaders).
4. OPCIONAL: save pronto em `save-pronto`.

## O que o AURA muda neste runtime
- `crates/victory-gpu/src/aura.rs`: ritmo de frames numa grade fixa (`VICTORY_PACE_FPS`) e distância de detalhe que segue o fps (`VICTORY_DYN_LOD=low,high,min,max`).
- Nome AURA na janela e nas mensagens; nenhum caminho de compilação no exe de release (`AURA_RELEASE`).

## Créditos
Old Wolf / Simo (`bymsec/victory-rx580`), construído sobre o [VIctory](https://github.com/Marvisak/VIctory) de Marvisak e colaboradores. O README original está em [README-oldwolf.md](README-oldwolf.md). Licença GPL-3.0-or-later ([LICENSE](LICENSE)).
