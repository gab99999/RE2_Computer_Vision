-- GameShark: 800CFD4E
-- MainRAM:   0CFD4E
-- Significado: HP / vida atual do Leon

-- GameShark: 800CFE10
-- MainRAM:   0CFE10
-- Significado: condição do Leon
-- Uso documentado: "Always Fine Condition"

-- GameShark: 800D482C
-- MainRAM:   0D482C
-- Significado: Character Modifier
-- 0000 = Leon normal
-- 0002 = Leon com Sidepack
-- 000C = Hunk
-- 000D = Tofu
-- 000E = Ada

-- GameShark: 800D48C0
-- MainRAM:   0D48C0
-- Significado: estado do Backpack / Sidepack
-- Uso documentado: Always Have Backpack Equipped
-- 0001 = equipado

## Engine - Player Base

-- GameShark/CPU: 800CFBF8
-- MainRAM:       0CFBF8
-- Significado: início da estrutura G.Player

-- GameShark/CPU: 800CFC30
-- MainRAM:       0CFC30
-- Significado: Player.Pos_x

-- GameShark/CPU: 800CFC34
-- MainRAM:       0CFC34
-- Significado: Player.Pos_y

-- GameShark/CPU: 800CFC38
-- MainRAM:       0CFC38
-- Significado: Player.Pos_z

-- GameShark/CPU: 800CFC6C
-- MainRAM:       0CFC6C
-- Significado: Player.Cdir_x

-- GameShark/CPU: 800CFC6E
-- MainRAM:       0CFC6E
-- Significado: Player.Cdir_y

-- GameShark/CPU: 800CFC70
-- MainRAM:       0CFC70
-- Significado: Player.Cdir_z

-- GameShark/CPU: 800CFCFE
-- MainRAM:       0CFCFE
-- Significado: Player.nFloor

## Player State/Action

-- GameShark/CPU: 800CFD42
-- MainRAM:       0CFD42
-- Significado: Player.In_screen

-- GameShark/CPU: 800CFD43
-- MainRAM:       0CFD43
-- Significado: Player.Model_Tex_type

-- GameShark/CPU: 800CFD44
-- MainRAM:       0CFD44
-- Significado: Player.Move_no

-- GameShark/CPU: 800CFD45
-- MainRAM:       0CFD45
-- Significado: Player.Move_cnt

-- GameShark/CPU: 800CFD46
-- MainRAM:       0CFD46
-- Significado: Player.Hokan_flg

-- GameShark/CPU: 800CFD47
-- MainRAM:       0CFD47
-- Significado: Player.Mplay_flg

-- GameShark/CPU: 800CFD48
-- MainRAM:       0CFD48
-- Significado: Player.Root_ck_cnt

-- GameShark/CPU: 800CFD49
-- MainRAM:       0CFD49
-- Significado: Player.D_life_u

-- GameShark/CPU: 800CFD4A
-- MainRAM:       0CFD4A
-- Significado: Player.D_life_c

-- GameShark/CPU: 800CFD4B
-- MainRAM:       0CFD4B
-- Significado: Player.D_life_d

-- GameShark/CPU: 800CFD4C
-- MainRAM:       0CFD4C
-- Significado: Player.Status_flg

-- GameShark/CPU: 800CFD4E
-- MainRAM:       0CFD4E
-- Significado: Player.Life

-- GameShark/CPU: 800CFD50
-- MainRAM:       0CFD50
-- Significado: Player.Timer0

-- GameShark/CPU: 800CFD52
-- MainRAM:       0CFD52
-- Significado: Player.Timer1

-- GameShark/CPU: 800CFD54
-- MainRAM:       0CFD54
-- Significado: Player.Fpos_x

-- GameShark/CPU: 800CFD56
-- MainRAM:       0CFD56
-- Significado: Player.Fpos_y

-- GameShark/CPU: 800CFD58
-- MainRAM:       0CFD58
-- Significado: Player.Fpos_z

-- GameShark/CPU: 800CFD5A
-- MainRAM:       0CFD5A
-- Significado: Player.Max_life

-- GameShark/CPU: 800CFD5C
-- MainRAM:       0CFD5C
-- Significado: Player.Base_pos_x

-- GameShark/CPU: 800CFD5E
-- MainRAM:       0CFD5E
-- Significado: Player.Base_pos_y

-- GameShark/CPU: 800CFD60
-- MainRAM:       0CFD60
-- Significado: Player.Base_pos_z

-- GameShark/CPU: 800CFDC8
-- MainRAM:       0CFDC8
-- Significado: Player.Damage_flg

-- GameShark/CPU: 800CFDCA
-- MainRAM:       0CFDCA
-- Significado: Player.Damage_no

-- GameShark/CPU: 800CFDCB
-- MainRAM:       0CFDCB
-- Significado: Player.Damage_cnt

## Location

-- GameShark: 300D481C
-- MainRAM:   0D481C
-- Significado: Location Modifier — Stage

-- GameShark: 300D481E
-- MainRAM:   0D481E
-- Significado: Location Modifier — Room

## Save/Location

-- GameShark/CPU: 800D481C
-- MainRAM:       0D481C
-- Significado: SaveData.Stage_no

-- GameShark/CPU: 800D481E
-- MainRAM:       0D481E
-- Significado: SaveData.Room_no

-- GameShark/CPU: 800D4820
-- MainRAM:       0D4820
-- Significado: SaveData.Cut_no

-- GameShark/CPU: 800D4822
-- MainRAM:       0D4822
-- Significado: SaveData.Room_no_old

-- GameShark/CPU: 800D4824
-- MainRAM:       0D4824
-- Significado: SaveData.Cut_no_old

## Save/HP

-- GameShark/CPU: 800D46BE
-- MainRAM:       0D46BE
-- Significado: SaveData.Pl_life

-- GameShark/CPU: 800D46C6
-- MainRAM:       0D46C6
-- Significado: SaveData.Pl_pos_x

-- GameShark/CPU: 800D46C8
-- MainRAM:       0D46C8
-- Significado: SaveData.Pl_pos_y

-- GameShark/CPU: 800D46CA
-- MainRAM:       0D46CA
-- Significado: SaveData.Pl_pos_z

## Inventory

-- GameShark: 800D4A3C
-- MainRAM:   0D4A3C
-- Significado: 1º slot de item

-- GameShark: 800D4A40
-- MainRAM:   0D4A40
-- Significado: 2º slot

-- GameShark: 800D4A44
-- MainRAM:   0D4A44
-- Significado: 3º slot

-- GameShark: 800D4A48
-- MainRAM:   0D4A48
-- Significado: 4º slot

-- GameShark: 800D4A4C
-- MainRAM:   0D4A4C
-- Significado: 5º slot

-- GameShark: 800D4A50
-- MainRAM:   0D4A50
-- Significado: 6º slot

-- GameShark: 800D4A54
-- MainRAM:   0D4A54
-- Significado: 7º slot

-- GameShark: 800D4A58
-- MainRAM:   0D4A58
-- Significado: 8º slot

-- GameShark: 800D4A5C
-- MainRAM:   0D4A5C
-- Significado: 9º slot
-- Requer backpack

-- GameShark: 800D4A60
-- MainRAM:   0D4A60
-- Significado: 10º slot
-- Requer backpack

-- GameShark: 800D4A64
-- MainRAM:   0D4A64
-- Significado: posição especial do Lighter

# Quantidade

-- GameShark: 300D4A3D
-- MainRAM:   0D4A3D
-- Significado: quantidade do slot 1

-- GameShark: 300D4A41
-- MainRAM:   0D4A41
-- Significado: quantidade do slot 2

-- GameShark: 300D4A45
-- MainRAM:   0D4A45
-- Significado: quantidade do slot 3

-- GameShark: 300D4A49
-- MainRAM:   0D4A49
-- Significado: quantidade do slot 4

-- GameShark: 300D4A4D
-- MainRAM:   0D4A4D
-- Significado: quantidade do slot 5

-- GameShark: 300D4A51
-- MainRAM:   0D4A51
-- Significado: quantidade do slot 6

-- GameShark: 300D4A55
-- MainRAM:   0D4A55
-- Significado: quantidade do slot 7

-- GameShark: 300D4A59
-- MainRAM:   0D4A59
-- Significado: quantidade do slot 8

-- GameShark: 300D4A5D
-- MainRAM:   0D4A5D
-- Significado: quantidade do slot 9

-- GameShark: 300D4A61
-- MainRAM:   0D4A61
-- Significado: quantidade do slot 10

-- GameShark: 300D4A65
-- MainRAM:   0D4A65
-- Significado: quantidade do Lighter

## Chest

-- GameShark: 800D4A68
-- MainRAM:   0D4A68
-- Significado: 1º slot do baú

-- GameShark: 800D4A6C
-- MainRAM:   0D4A6C
-- Significado: 2º slot

-- GameShark: 800D4A70
-- MainRAM:   0D4A70
-- Significado: 3º slot

-- GameShark: 800D4A74
-- MainRAM:   0D4A74
-- Significado: 4º slot

-- GameShark: 800D4A78
-- MainRAM:   0D4A78
-- Significado: 5º slot

-- GameShark: 800D4A7C
-- MainRAM:   0D4A7C
-- Significado: 6º slot

-- GameShark: 800D4A80
-- MainRAM:   0D4A80
-- Significado: 7º slot

-- GameShark: 800D4A84
-- MainRAM:   0D4A84
-- Significado: 8º slot

-- GameShark: 800D4A88
-- MainRAM:   0D4A88
-- Significado: 9º slot

-- GameShark: 800D4A8C
-- MainRAM:   0D4A8C
-- Significado: 10º slot

-- GameShark: 800D4A90
-- MainRAM:   0D4A90
-- Significado: 11º slot

-- GameShark: 800D4A94
-- MainRAM:   0D4A94
-- Significado: 12º slot

-- GameShark: 800D4A98
-- MainRAM:   0D4A98
-- Significado: 13º slot

-- GameShark: 800D4A9C
-- MainRAM:   0D4A9C
-- Significado: 14º slot

-- GameShark: 800D4AA0
-- MainRAM:   0D4AA0
-- Significado: 15º slot

-- GameShark: 800D4AA4
-- MainRAM:   0D4AA4
-- Significado: 16º slot

-- GameShark: 800D4AA8
-- MainRAM:   0D4AA8
-- Significado: 17º slot

-- GameShark: 800D4AAC
-- MainRAM:   0D4AAC
-- Significado: 18º slot

-- GameShark: 800D4AB0
-- MainRAM:   0D4AB0
-- Significado: 19º slot

-- GameShark: 800D4AB4
-- MainRAM:   0D4AB4
-- Significado: 20º slot

-- GameShark: 800D4AB8
-- MainRAM:   0D4AB8
-- Significado: 21º slot

-- GameShark: 800D4ABC
-- MainRAM:   0D4ABC
-- Significado: 22º slot

-- GameShark: 800D4AC0
-- MainRAM:   0D4AC0
-- Significado: 23º slot

-- GameShark: 800D4AC4
-- MainRAM:   0D4AC4
-- Significado: 24º slot

-- GameShark: 800D4AC8
-- MainRAM:   0D4AC8
-- Significado: 25º slot

-- GameShark: 800D4ACC
-- MainRAM:   0D4ACC
-- Significado: 26º slot

-- GameShark: 800D4AD0
-- MainRAM:   0D4AD0
-- Significado: 27º slot

-- GameShark: 800D4AD4
-- MainRAM:   0D4AD4
-- Significado: 28º slot

-- GameShark: 800D4AD8
-- MainRAM:   0D4AD8
-- Significado: 29º slot

-- GameShark: 800D4ADC
-- MainRAM:   0D4ADC
-- Significado: 30º slot

-- GameShark: 800D4AE0
-- MainRAM:   0D4AE0
-- Significado: 31º slot

-- GameShark: 800D4AE4
-- MainRAM:   0D4AE4
-- Significado: 32º slot

-- GameShark: 800D4AE8
-- MainRAM:   0D4AE8
-- Significado: 33º slot

-- GameShark: 800D4AEC
-- MainRAM:   0D4AEC
-- Significado: 34º slot

-- GameShark: 800D4AF0
-- MainRAM:   0D4AF0
-- Significado: 35º slot

-- GameShark: 800D4AF4
-- MainRAM:   0D4AF4
-- Significado: 36º slot

-- GameShark: 800D4AF8
-- MainRAM:   0D4AF8
-- Significado: 37º slot

-- GameShark: 800D4AFC
-- MainRAM:   0D4AFC
-- Significado: 38º slot

-- GameShark: 800D4B00
-- MainRAM:   0D4B00
-- Significado: 39º slot

-- GameShark: 800D4B04
-- MainRAM:   0D4B04
-- Significado: 40º slot

-- GameShark: 800D4B08
-- MainRAM:   0D4B08
-- Significado: 41º slot

-- GameShark: 800D4B0C
-- MainRAM:   0D4B0C
-- Significado: 42º slot

-- GameShark: 800D4B10
-- MainRAM:   0D4B10
-- Significado: 43º slot

-- GameShark: 800D4B14
-- MainRAM:   0D4B14
-- Significado: 44º slot

-- GameShark: 800D4B18
-- MainRAM:   0D4B18
-- Significado: 45º slot

-- GameShark: 800D4B1C
-- MainRAM:   0D4B1C
-- Significado: 46º slot

-- GameShark: 800D4B20
-- MainRAM:   0D4B20
-- Significado: 47º slot

-- GameShark: 800D4B24
-- MainRAM:   0D4B24
-- Significado: 48º slot

-- GameShark: 800D4B28
-- MainRAM:   0D4B28
-- Significado: 49º slot

-- GameShark: 800D4B2C
-- MainRAM:   0D4B2C
-- Significado: 50º slot

-- GameShark: 800D4B30
-- MainRAM:   0D4B30
-- Significado: 51º slot

-- GameShark: 800D4B34
-- MainRAM:   0D4B34
-- Significado: 52º slot

-- GameShark: 800D4B38
-- MainRAM:   0D4B38
-- Significado: 53º slot

-- GameShark: 800D4B3C
-- MainRAM:   0D4B3C
-- Significado: 54º slot

-- GameShark: 800D4B40
-- MainRAM:   0D4B40
-- Significado: 55º slot

-- GameShark: 800D4B44
-- MainRAM:   0D4B44
-- Significado: 56º slot

-- GameShark: 800D4B48
-- MainRAM:   0D4B48
-- Significado: 57º slot

-- GameShark: 800D4B4C
-- MainRAM:   0D4B4C
-- Significado: 58º slot

-- GameShark: 800D4B50
-- MainRAM:   0D4B50
-- Significado: 59º slot

-- GameShark: 800D4B54
-- MainRAM:   0D4B54
-- Significado: 60º slot

-- GameShark: 800D4B58
-- MainRAM:   0D4B58
-- Significado: 61º slot

-- GameShark: 800D4B5C
-- MainRAM:   0D4B5C
-- Significado: 62º slot

-- GameShark: 800D4B60
-- MainRAM:   0D4B60
-- Significado: 63º slot

## Files

-- GameShark: 300D4B68
-- MainRAM:   0D4B68
-- Significado: 1º file

-- GameShark: 300D4B69
-- MainRAM:   0D4B69
-- Significado: 2º file

-- GameShark: 300D4B6A
-- MainRAM:   0D4B6A
-- Significado: 3º file

-- GameShark: 300D4B6B
-- MainRAM:   0D4B6B
-- Significado: 4º file

-- GameShark: 300D4B6C
-- MainRAM:   0D4B6C
-- Significado: 5º file

-- GameShark: 300D4B6D
-- MainRAM:   0D4B6D
-- Significado: 6º file

-- GameShark: 300D4B6E
-- MainRAM:   0D4B6E
-- Significado: 7º file

-- GameShark: 300D4B6F
-- MainRAM:   0D4B6F
-- Significado: 8º file

-- GameShark: 300D4B70
-- MainRAM:   0D4B70
-- Significado: 9º file

-- GameShark: 300D4B71
-- MainRAM:   0D4B71
-- Significado: 10º file

-- GameShark: 300D4B72
-- MainRAM:   0D4B72
-- Significado: 11º file

-- GameShark: 300D4B73
-- MainRAM:   0D4B73
-- Significado: 12º file

-- GameShark: 300D4B74
-- MainRAM:   0D4B74
-- Significado: 13º file

-- GameShark: 300D4B75
-- MainRAM:   0D4B75
-- Significado: 14º file

-- GameShark: 300D4B76
-- MainRAM:   0D4B76
-- Significado: 15º file

-- GameShark: 300D4B77
-- MainRAM:   0D4B77
-- Significado: 16º file

-- GameShark: 300D4B78
-- MainRAM:   0D4B78
-- Significado: 17º file

-- GameShark: 300D4B79
-- MainRAM:   0D4B79
-- Significado: 18º file

-- GameShark: 300D4B7A
-- MainRAM:   0D4B7A
-- Significado: 19º file

-- GameShark: 300D4B7B
-- MainRAM:   0D4B7B
-- Significado: 20º file

-- GameShark: 300D4B7C
-- MainRAM:   0D4B7C
-- Significado: 21º file

-- GameShark: 300D4B7D
-- MainRAM:   0D4B7D
-- Significado: 22º file

-- GameShark: 300D4B7E
-- MainRAM:   0D4B7E
-- Significado: 23º file

-- GameShark: 300D4B7F
-- MainRAM:   0D4B7F
-- Significado: 24º file

## Infinite Ammo

-- GameShark: 800D46CC
-- MainRAM:   0D46CC
-- Significado: região do cheat interno de Infinite Ammo

-- GameShark: 800D46CE
-- MainRAM:   0D46CE
-- Significado: segunda palavra da região

# Activation

800D46CC FF00
800D46CE FFFF

# Deactivation

800D46CC 2000
800D46CE 0000

## Camera

-- GameShark: 800CFBAA
-- MainRAM:   0CFBAA
-- Significado: Camera Scenery RAM Modifier
-- # precisa de teste específico no Leon A

## Special modes

-- GameShark: 800CFB74
-- MainRAM:   0CFB74
-- Significado: seletor de modo especial

-- 0048 = 4th Survivor
-- 0049 = Tofu Survivor

-- GameShark: 800CFB98
-- MainRAM:   0CFB98
-- Significado: Extreme Battle — Characters & Levels
-- 0200 = todos


## Scenario
-- GameShark: 300CFBDB
-- MainRAM:   0CFBDB
-- Significado: Start on 2nd Scenario From New Game
-- 0040

## Quick Acess

-- GameShark: 800D5C00
-- MainRAM:   0D5C00
-- Significado: Quick Access command

-- 0001 = Chest
-- 0002 = Item
-- 0003 = Map

-- GameShark: 300D4231
-- MainRAM:   0D4231
-- Significado: helper do Quick Item Access
-- NÃO é o RNG

## Timer Last Boss

-- GameShark: 800D4832
-- MainRAM:   0D4832
-- Significado: Stop Clock When Fighting Last Boss

-- Código:
800D4832 012C

## Events Flags

-- MainRAM: 0D482E
-- até:     0D4926
-- passo:   0x02
-- tamanho: 16-bit
-- Significado: região de flags usada pelo sistema de eventos

0D482E
0D4830
0D4832
0D4834
...
0D4922
0D4924
0D4926

## Global Engine

-- GameShark/CPU: 800CE304
-- MainRAM:       0CE304
-- Significado: G.Padd1

-- GameShark/CPU: 800CE306
-- MainRAM:       0CE306
-- Significado: G.Padd1_trg

-- GameShark/CPU: 800CE318
-- MainRAM:       0CE318
-- Significado: G.Random
-- Estado do RNG da engine

-- GameShark/CPU: 800CE31C
-- MainRAM:       0CE31C
-- Significado: G.pPl_emd_top

-- GameShark/CPU: 800CE324
-- MainRAM:       0CE324
-- Significado: G.pRoom

-- GameShark/CPU: 800CE32C
-- MainRAM:       0CE32C
-- Significado: G.pFree_work

-- GameShark/CPU: 800CE330
-- MainRAM:       0CE330
-- Significado: G.pEm

-- GameShark/CPU: 800CFBF8
-- MainRAM:       0CFBF8
-- Significado: G.Player

## Enemys

ENEMY_WORK* pEnemy[34];

-- GameShark/CPU: 800CFE14
-- MainRAM:       0CFE14
-- Significado: G.pEnemy[0]

pEnemy[1]  = 800CFE18
pEnemy[2]  = 800CFE1C
pEnemy[3]  = 800CFE20
...
pEnemy[33] = 800CFE98

ou

-- MainRAM:
0CFE14 + (index * 4)

-- index:
0 até 33

# details

Id
Pos_x
Pos_y
Pos_z
Cdir_x
Cdir_y
Cdir_z
Move_no
Life
Max_life
Status_flg
Damage_flg
Damage_no
Damage_cnt
...

0CFE14
   ↓
ler ponteiro Enemy[0]
   ↓
seguir ponteiro
   ↓
Enemy_WORK
   ├── +08 = Id
   ├── +38 = Pos_x
   ├── +3C = Pos_y
   ├── +40 = Pos_z
   ├── +74 = Cdir_x
   ├── +76 = Cdir_y
   ├── +78 = Cdir_z
   ├── +4? = Move_no
   ├── +156? = Life
   └── ...

## Randomness

-- GameShark/CPU: 800CE318
-- MainRAM:       0CE318
-- Significado: G.Random

## Screen

G.Status_flg = 0x0CFBD8
STAT_STATUS_SCREEN = 0x00008000

Se STAT_STATUS_SCREEN == 0 --> Gameplay
Se STAT_STATUS_SCREEN == 1 --> Outra tela (Inventário, báu, mapa, etc...)

# Status ST

0x0D5C00 = 0001 → Chest
0x0D5C00 = 0002 → Item
0x0D5C00 = 0003 → Map

| Endereço MainRAM | Campo              |
| ---------------- | ------------------ |
| `0x0D5BF0`       | `St.Main_rtn`      |
| `0x0D5BF1`       | `St.Sub_rtn0`      |
| `0x0D5BF2`       | `St.Sub_rtn1`      |
| `0x0D5BF3`       | `St.Sub_rtn2`      |
| `0x0D5BF8`       | `St.Equip_item_no` |
| `0x0D5BFC`       | `St.Icursol_main`  |
| `0x0D5BFE`       | `St.Mcursol0`      |
| `0x0DB5FF`       | `St.Mcursol1`      |
| `0x0D5C00`       | `St.St_type`       |
| `0x0D5C01`       | `St.F_sel_book`    |
| `0x0D5C02`       | `St.F_sel_file`    |
| `0x0D5C03`       | `St.F_page_no`     |
| `0x0D5C04`       | `St.Itembox_tpage` |
| `0x0D5C05`       | `St.Fread_char`    |
| `0x0D5C06`       | `St.Exit_flg`      |
| `0x0D5C09`       | `St.File_flg`      |
| `0x0D5C0A`       | `St.Map_no`        |
| `0x0D5C14`       | `St.Ibox_sel`      |

| Endereço MainRAM | Campo              | Significado                                                                                                                                                                        |
| ---------------- | ------------------ | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `0x0D5BF0`       | `St.Main_rtn`      | **Estado principal da tela de Status.** Controla em qual etapa principal do sistema de menu o jogo está.                                                                           |
| `0x0D5BF1`       | `St.Sub_rtn0`      | **Subestado 0** da máquina de estados do menu. É usado internamente para controlar uma etapa específica dentro do estado principal.                                                |
| `0x0D5BF2`       | `St.Sub_rtn1`      | **Subestado 1** do menu. Mesmo conceito: estado interno de execução.                                                                                                               |
| `0x0D5BF3`       | `St.Sub_rtn2`      | **Subestado 2** do menu.                                                                                                                                                           |
| `0x0D5BF8`       | `St.Equip_item_no` | **Número/índice do slot do item equipado.** Indica qual posição do inventário contém o item atualmente equipado.                                                                   |
| `0x0D5BFC`       | `St.Icursol_main`  | **Cursor principal do inventário.** Indica qual slot do inventário está selecionado. O código usa esse valor diretamente para acessar `G.Item_work`.                               |
| `0x0D5BFE`       | `St.Mcursol0`      | **Cursor/seleção do menu principal do Status.** O jogo usa, por exemplo, o valor `2` para entrar no contexto de manipulação dos itens do inventário.                               |
| `0x0D5BFF`       | `St.Mcursol1`      | **Cursor/seleção de um segundo nível do menu.** É outro cursor interno usado pelo sistema de Status.                                                                               |
| `0x0D5C00`       | `St.St_type`       | **Tipo de tela/modo do Status.** É um dos campos mais importantes para nós. Os códigos documentados incluem `1 = baú`, `2 = item/inventário`, `3 = mapa`.                          |
| `0x0D5C01`       | `St.F_sel_book`    | **Livro/categoria de arquivo selecionada.** Faz parte do sistema de seleção dos arquivos.                                                                                          |
| `0x0D5C02`       | `St.F_sel_file`    | **Arquivo selecionado** dentro da categoria/livro.                                                                                                                                 |
| `0x0D5C03`       | `St.F_page_no`     | **Página atual do arquivo.** O código usa esse valor para avançar para a página correspondente do arquivo.                                                                         |
| `0x0D5C04`       | `St.Itembox_tpage` | **Estado/página de textura usada pela interface do baú.** `tpage` vem de *texture page*; é um dado gráfico interno, não o conteúdo do baú.                                         |
| `0x0D5C05`       | `St.Fread_char`    | **Estado de leitura/exibição do arquivo.** Quando diferente de zero, o código altera o `file_no` e considera `F_page_no`, indicando que está tratando a leitura/página do arquivo. |
| `0x0D5C06`       | `St.Exit_flg`      | **Flag de saída do menu/tela de Status.** Indica que o fluxo está entrando em processo de saída.                                                                                   |
| `0x0D5C09`       | `St.File_flg`      | **Flag relacionada ao sistema de arquivos/documentos.** Faz parte do estado usado pela interface de arquivos.                                                                      |
| `0x0D5C0A`       | `St.Map_no`        | **Número do mapa atualmente selecionado/exibido** dentro do sistema de mapa.                                                                                                       |
| `0x0D5C14`       | `St.Ibox_sel`      | **Seleção do item no baú.** Guarda a seleção/cursor relacionado ao item dentro da interface do Item Box.                                                                           |

