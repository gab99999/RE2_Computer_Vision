# RAM — Sem informação útil confirmada

**Projeto:** Resident Evil 2 PS1 — NTSC-U, Leon A (`SLUS_007.48`)

Este arquivo reúne campos testados ou observados sem interpretação confiável. Não significa que sejam inúteis, apenas que ainda não demonstraram utilidade prática.

## Jogador (`01_jogador.lua`)

- `InScreen` (`0x0CFD42`): significado não confirmado.
- `ModelTexType` (`0x0CFD43`): sem interpretação confirmada.
- `HokanFlg` (`0x0CFD46`), `MplayFlg` (`0x0CFD47`) e `RootCkCnt` (`0x0CFD48`): sem comportamento útil identificado.
- `DLifeC` (`0x0CFD4A`): não mudou nos testes.
- `DLifeD` (`0x0CFD4B`): permaneceu em `256`.
- `Timer1` (`0x0CFD52`), `StatusFlg` (`0x0CFD4C`): sem interpretação confirmada.
- `DamageFlg` (`0x0CFDC8`) e `DamageNo` (`0x0CFDCA`): sem mudanças conclusivas.

## Localização/câmera (`02_localizacao_camera.lua`)

- `RoomNoOld` (`0x0D4822`): mudanças aparentemente aleatórias.
- `CameraScenery` (`0x0CFBAA`): nenhuma mudança observada.

## Save data (`03_save_data.lua`)

- `Pos_X/Y/Z` (`0x0D46C6–0x0D46CA`): não correspondem diretamente à posição atual do jogador; não foi descoberta uma aplicação útil.

## Menu (`08_menu.lua`)

- `ScreenStatus` (`0x0CFBD8`) e `StType` (`0x0D5C00`): valores ainda sem interpretação confiável.

**Observação:** não investir mais tempo nesses campos sem uma hipótese específica ou uma situação de teste que possa esclarecer seu significado.