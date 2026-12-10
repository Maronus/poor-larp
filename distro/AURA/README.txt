(EXPERIMENTAL) AURA PARA AMD
============================

ISTO E APENAS UM EXPERIMENTO para tentar rodar o AURA em placas AMD.
Nao foi testado em nenhuma placa AMD. Pode nao abrir, travar ou ter
problemas graficos. Se der problema, mande o arquivo logs\play.log.

(LEMBRANDO QUE ESTA BUILD FOI TESTADA E FEITA DIRETAMENTE PARA MEU PC "GTX1660 6GB, 16RAM, WIN10, DRIVER 621.57 E XEON E5 2640 V3)
(E CASO TENHA CONFIGURACOES PRONTA NO SETTINGS.INI FORAM FEITAS TOTALMENTE PARA MINHA CONFIGURACAO)

PLACAS: AMD Radeon RX 6000 ou mais nova (RX 6600, 6700, 7000, 9000...).
NAO FUNCIONA: RX 580, RX 570, RX 5000, Vega (o driver delas nao tem o
recurso do DirectX 12 que o jogo exige; o jogo fecha em segundos).

PT-BR
1. Extraia o zip inteiro (nao abra os arquivos de dentro do WinRAR).
2. configure.cmd: digite o caminho da pasta onde esta o game_scarlett_master.exe.
3. aura.cmd abre o jogo. A primeira abertura compila as pipelines e os
   shaders para a sua placa (demora, uma vez). Nao feche antes de 100%.
4. OPCIONAL: save pronto na pasta save-pronto. Copie save-pronto\0009000000000001
   para AURA\data\7952987A\saves (feche o jogo antes; faca backup do seu save).
Se a geracao de frames der problema numa RX 9000: em options.ini troque
fsr_fg_version = default por fsr_fg_version = 3.1.
Logs: logs\play.log.

EN
(EXPERIMENTAL) AURA FOR AMD - only an experiment to try running AURA on
AMD cards. Untested on any AMD card. Radeon RX 6000 or newer only; RX 580,
RX 5000 and Vega do not work. Extract the whole zip, run configure.cmd
(path to game_scarlett_master.exe), then aura.cmd. Send logs\play.log
if it fails.

bin\xess: frame generation files, see bin\xess\LICENSE.txt.
GPL-3.0-or-later. No game files are included.
