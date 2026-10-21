# Protocolo de Validação de Addresses - Resident Evil 2 (SLUS-00748)

Este documento orienta a execução dos scripts independentes de validação de memória no BizHawk para o projeto de Visão Computacional e Reinforcement Learning.

---

## 1. Como Executar os Scripts no BizHawk
1. Abra o BizHawk e carregue a ROM de **Resident Evil 2 (Leon Disc - SLUS-00748)**.
2. No menu superior, vá em **Tools** > **Lua Console**.
3. No console Lua, clique em **Script** > **Open Script** e selecione o arquivo correspondente ao grupo desejado (ex: `01_jogador.lua`).
4. Para pausar ou encerrar o teste, feche a janela do script ou pare a execução diretamente no Lua Console.

---

## 2. Estado Inicial Recomendado
* Inicie um novo jogo (Leon A) ou carregue um save state logo no início (ex: sala de guarda da delegacia ou corredor principal com acesso a baú e itens).

---

## 3. Ações de Teste por Conjunto
* **01_jogador.lua:** Fique parado, corra em linha reta, mude de direção, deixe um zumbi morder o Leon para verificar variação de `Life` e `DamageFlg`.
* **02_localizacao_camera.lua:** Caminhe entre salas diferentes e atravesse portas para observar as mudanças em `Stage`, `Room` e `CutNo`.
* **03_save_data.lua:** Compare a posição e vida atuais com os dados gravados ao interagir com uma máquina de escrever.
* **04_inventario.lua:** Abra o inventário, colete um item, mova-o de slot e verifique se os IDs e quantidades refletem corretamente.
* **05_bau.lua:** Deposite e retire itens do baú (Item Box), navegando com as setas do teclado para inspecionar os slots.
* **06_event_flags.lua:** Interaja com portas trancadas, pegue chaves e observe quais bits/bytes mudam no bloco de flags.
* **07_inimigos.lua:** Entre em uma sala vazia (contador deve zerar) e depois aproxime-se de inimigos vivos para verificar ponteiros válidos.
* **08_menu.lua:** Abra o menu de pausa, inventário, mapa e baú para confirmar os estados conhecidos de `MainRtn`.

---

## 4. Tabela de Acompanhamento de Validação

| Conjunto | Status | Evidência | Pendências |
| :--- | :--- | :--- | :--- |
| **01. Jogador** | Não testado | — | Validar movimentação e dano |
| **02. Localização/Câmera** | Não testado | — | Validar transições de salas |
| **03. SaveData** | Não testado | — | Comparar com dados ativos |
| **04. Inventário** | Não testado | — | Validar layout dos 10 slots |
| **05. Baú** | Não testado | — | Validar capacidade e offset |
| **06. EventFlags** | Não testado | — | Mapear eventos controlados |
| **07. Inimigos** | Não testado | — | Validar estabilidade dos ponteiros |
| **08. Menu** | Parcialmente testado | Observações empíricas prévias | Conferências pontuais de apoio |