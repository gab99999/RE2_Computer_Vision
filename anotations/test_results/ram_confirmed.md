# RAM — Dados confirmados

**Projeto:** Resident Evil 2 PS1 — NTSC-U, Leon A (`SLUS_007.48`)

## Jogador (`01_jogador.lua`)

- `Life`: `0x0CFD4E` — vida atual.
- `MaxLife`: `0x0CFD5A` — vida máxima.
- `DLifeU`: `0x0CFD49` — condição: `0` Fine, `1` Caution, `2` Danger.
- `Fpos_X/Y/Z`: `0x0CFD54`, `0x0CFD56`, `0x0CFD58` — posição no mundo do jogo.

## Localização/câmera (`02_localizacao_camera.lua`)

- `Stage`: `0x0D481C` — identificação do estágio.
- `Room`: `0x0D481E` — identificação da sala.
- `CutNo`: `0x0D4820` — identificação do corte de câmera; pode ser `0` em menus/arquivos/baú.
- `CutNoOld`: `0x0D4824` — corte anterior.

**Aplicação:** `Stage` + `Room` podem fornecer rótulos automáticos para classificação de cenas. `CutNo` pode ajudar a detectar transições de câmera.

## Inventário (`04_inventario.lua`)

- `BaseSlot`: `0x0D4A3C`.
- `LighterSlot`: `0x0D4A64`.
- `LighterQty`: `0x0D4A65`.
- `BackpackState`: `0x0D48C0`.
- A leitura dos slots e do inventário foi testada pelo usuário e está funcionando.

## Baú (`05_bau.lua`)

- `BaseSlot`: `0x0D4A68`.
- Estrutura testada: 63 slots, 4 bytes por slot.
- Leitura do baú validada pelo usuário.

## Event flags (`06_event_flags.lua`)

- Região investigada: `0x0D482E–0x0D4926`.
- Região confirmada como relacionada a event flags por teste prático: uso do cartão azul no computador do Hall 1F.
- Significado de cada flag individual ainda não mapeado.

## Menu (`08_menu.lua`)

- `MainRtn`: `0x0D5BF0`.
- Valor `2` observado durante o jogo; valor `1` observado em estados semelhantes a menus.
- Campos principais do script foram praticamente testados.

**Importante:** “confirmado” significa que o comportamento descrito foi observado nos testes. Não implica que todos os endereços ou todas as interpretações possíveis do jogo tenham sido mapeados.