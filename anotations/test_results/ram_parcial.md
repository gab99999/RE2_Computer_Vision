# RAM — Parcialmente validada

**Projeto:** Resident Evil 2 PS1 — NTSC-U, Leon A (`SLUS_007.48`)

## `01_jogador.lua` — Jogador

- `Life` (`0x0CFD4E`) e `MaxLife` (`0x0CFD5A`): confirmados.
- `DLifeU` (`0x0CFD49`): condição — `0` Fine, `1` Caution, `2` Danger.
- `Fpos_X/Y/Z` (`0x0CFD54–0x0CFD58`): posição do jogador no mundo, não coordenadas de tela.
- `MoveNo` (`0x0CFD44`): relacionado a movimento/animação, mas os valores se sobrepõem entre ações e situações.
- `MoveCnt` (`0x0CFD45`): contador de animação; significado exato desconhecido.
- `Timer0` (`0x0CFD50`): comportamento observado, mas significado não totalmente esclarecido.
- `BasePos_X/Y/Z` (`0x0CFD5C–0x0CFD60`): possíveis dados úteis para detectar colisões ou agente preso; não confirmado.
- `DamageCnt` (`0x0CFDCB`): assumiu valor `128` nos testes de dano causado/recebido; significado exato não confirmado.
- `DLifeC`, `DLifeD`, `DamageFlg`, `DamageNo` e demais campos: sem comportamento útil confirmado.

## `02_localizacao_camera.lua` — Localização e câmera

- `Stage` (`0x0D481C`) e `Room` (`0x0D481E`): validados com as salas conhecidas.
- `CutNo` (`0x0D4820`): identifica o corte de câmera, mas pode virar `0` ao abrir inventário, baú ou arquivo.
- `CutNoOld` (`0x0D4824`): guarda o corte anterior.
- `RoomNoOld` (`0x0D4822`): comportamento aparentemente irregular.
- `CameraScenery` (`0x0CFBAA`): sem mudanças conclusivas.

## `03_save_data.lua` — Save data

- `PlayerLife` (`0x0D46BE`): coincide com `Life`; redundante.
- `Pos_X/Y/Z` (`0x0D46C6–0x0D46CA`): diferem das coordenadas atuais do jogador; utilidade desconhecida.

## `07_inimigos.lua` — Inimigos/entidades

- Base presumida: `0x0CFE14`, 34 slots, espaçados em 4 bytes.
- Os 34 slots aparecem não nulos; alguns valores se repetem.
- Alguns valores mudam ao trocar de sala, inclusive entre salas sem inimigos visíveis.
- Não foram observadas mudanças claras ao pegar objeto, causar dano ou matar um inimigo.
- Hipótese: tabela de entidades/modelos da sala, possivelmente incluindo inimigos mortos, ocultos ou ainda não ativados.
- Slot `0` parece ter comportamento diferente.
- **Não confirmado:** que os 34 slots representem inimigos, que sejam ponteiros válidos ou que `34` seja o limite de inimigos.

## `08_menu.lua` — Menu

- Campos principais praticamente testados.
- `MainRtn` (`0x0D5BF0`): observado como `2` durante o jogo e `1` em estados semelhantes a menus.
- `ScreenStatus` (`0x0CFBD8`) e `StType` (`0x0D5C00`): significado não identificado.

**Prioridades:** investigar os dados dos inimigos e, se necessário, validar os campos restantes do jogador. Não repetir testes já concluídos.