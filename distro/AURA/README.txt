AURA v1.0.0 - Windows NVIDIA

SOMENTE PLACAS NVIDIA. AMD (ex.: RX 580) e Intel nao funcionam.
NVIDIA CARDS ONLY. AMD (e.g. RX 580) and Intel cards do not work.

(LEMBRANDO QUE ESTA BUILD FOI TESTADA E FEITA DIRETAMENTE PARA MEU PC "GTX1660 6GB, 16RAM, WIN10, DRIVER 621.57 E XEON E5 2640 V3)
(E CASO TENHA CONFIGURACOES PRONTA NO SETTINGS.INI FORAM FEITAS TOTALMENTE PARA MINHA CONFIGURACAO)

(NOTE: THIS BUILD WAS TESTED AND MADE FOR MY PC: GTX 1660 6GB, 16 GB RAM, WIN10, DRIVER 621.57, XEON E5-2640 V3)
(ANY READY-MADE SETTINGS IN SETTINGS.INI WERE MADE ENTIRELY FOR MY CONFIGURATION)

No game files are included. / Nenhum arquivo do jogo incluso.

PT-BR
1. Extraia o zip inteiro numa pasta sua (nao abra os arquivos de dentro do WinRAR).
2. Rode o configure.cmd e digite o caminho da pasta onde esta o game_scarlett_master.exe.
3. Uma vez so: botao direito em fix-nvidia-crash-ADMIN.cmd > Executar como administrador (heap de shaders da NVIDIA em 1024 MiB; evita o crash 0x887A0005).
4. Se voce ja jogava por outro larp: copie a pasta data\7952987A\saves da pasta antiga para AURA\data\7952987A\saves. Nao copie a pasta cache.
5. Abra o aura.cmd. Na primeira abertura o jogo compila as pipelines e os shaders para a sua placa (demora, e acontece uma vez so). Nao feche o jogo enquanto o contador nao chegar a 100%.
7. OPCIONAL: deixei um save na pasta save-pronto para quem nao tiver save ou nao quiser jogar o prologo. Copie a pasta save-pronto\0009000000000001 para AURA\data\7952987A\saves (feche o jogo antes; se ja tiver um save seu, faca backup dele).
Logs: logs\play.log, e cada execucao em logs\old.

EN
1. Extract the whole zip to a folder of yours (do not run files from inside WinRAR).
2. Run configure.cmd and type the path of the folder with game_scarlett_master.exe.
3. Once: right click fix-nvidia-crash-ADMIN.cmd > Run as administrator (NVIDIA shader heap at 1024 MiB; prevents the 0x887A0005 crash).
4. If you already played with another larp: copy data\7952987A\saves from the old folder to AURA\data\7952987A\saves. Do not copy the cache folder.
5. Open aura.cmd. On the first start the game compiles pipelines and shaders for your card (slow, once). Do not close the game before the counter reaches 100%.
7. OPTIONAL: there is a save in the save-pronto folder for anyone with no save or who wants to skip the prologue. Copy save-pronto\0009000000000001 into AURA\data\7952987A\saves (close the game first; back up your own save if you have one).
Logs: logs\play.log, and each run in logs\old.

bin\xess: frame generation files, see bin\xess\LICENSE.txt.

GPL-3.0-or-later. Source: AURA-v1.0.0-source.zip of the same release.
