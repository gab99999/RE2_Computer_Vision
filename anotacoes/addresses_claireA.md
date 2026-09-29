-- GameShark: 800CFD06
-- MainRAM:   0CFD06
-- Significado: HP / vida da Claire

-- GameShark: 800CFDC8
-- MainRAM:   0CFDC8
-- Significado: condição de Claire
-- Uso documentado: "Always Fine Condition"

-- GameShark: 800D47E4
-- MainRAM:   0D47E4
-- Significado: Character Modifier

-- GameShark: 800D4878
-- MainRAM:   0D4878
-- Significado: estado do backpack/sidepack
-- Código documentado: 0001 = equipado

## Local

# precisara de testes
-- GameShark: 300D47D4
-- MainRAM:   0D47D4
-- Significado: modificador de localização — componente Stage

-- GameShark: 300D47D6
-- MainRAM:   0D47D6  
-- Significado: modificador de localização — componente Room

## Inventario

-- GameShark: 300D49F5
-- MainRAM:   0D49F5
-- Significado: modificador do 1º slot de item

-- GameShark: 300D49F9
-- MainRAM:   0D49F9
-- Significado: modificador do 2º slot de item

-- GameShark: 300D49FD
-- MainRAM:   0D49FD
-- Significado: modificador do 3º slot de item

-- GameShark: 300D4A01
-- MainRAM:   0D4A01
-- Significado: modificador do 4º slot de item

-- GameShark: 300D4A05
-- MainRAM:   0D4A05
-- Significado: modificador do 5º slot de item

-- GameShark: 300D4A09
-- MainRAM:   0D4A09
-- Significado: modificador do 6º slot de item

-- GameShark: 300D4A0D
-- MainRAM:   0D4A0D
-- Significado: modificador do 7º slot de item

-- GameShark: 300D4A11
-- MainRAM:   0D4A11
-- Significado: modificador do 8º slot de item

-- GameShark: 300D4A15
-- MainRAM:   0D4A15
-- Significado: modificador do 9º slot de item

-- GameShark: 300D4A19
-- MainRAM:   0D4A19
-- Significado: modificador do 10º slot de item

-- GameShark: 300D4A1D
-- MainRAM:   0D4A1D
-- Significado: Lockpick

## Baú

-- GameShark: 800D4A20
-- MainRAM:   0D4A20
-- Significado: 1º slot do baú

-- GameShark: 800D4A24
-- MainRAM:   0D4A24
-- Significado: 2º slot

-- GameShark: 800D4A28
-- MainRAM:   0D4A28
-- Significado: 3º slot

...
    
-- GameShark: 800D4B18
-- MainRAM:   0D4B18
-- Significado: 63º slot

## Files 

-- GameShark: 300D4B20
-- MainRAM:   0D4B20
-- Significado: 1º file modifier

-- MainRAM:   0D4B21
-- Significado: 2º file modifier

-- MainRAM:   0D4B22
-- Significado: 3º file modifier

...
    
-- MainRAM:   0D4B37
-- Significado: 24º file modifier

## Ammo

# Infinite Ammo

-- GameShark: 800D4684
-- MainRAM:   0D4684
-- Significado: região usada pelo Infinite Ammo da Claire

-- GameShark: 800D4686
-- MainRAM:   0D4686
-- Significado: segunda palavra da região de Infinite Ammo

# ativacao

800D4684 FF00
800D4686 FFFF

# desativacao

800D4684 FF00
800D4686 FFFF

# outros

-- GameShark: 300D49F5
-- MainRAM:   0D49F5
-- Significado documentado: infinite handgun ammo (Claire)

-- GameShark: 300D4A01
-- MainRAM:   0D4A01
-- Significado documentado: infinite bow gun ammo (Claire)

-- GameShark: 300D4A09
-- MainRAM:   0D4A09
-- Significado documentado: infinite ink ribbons (Claire)


## cheats

-- GameShark: 800CFD82
-- MainRAM:   0CFD82
-- Significado: modificador "Almost All Enemies Don't Attack"

-- GameShark: 800CFD9C
-- MainRAM:   0CFD9C
-- Significado: modificador de múltiplos hits por disparo

-- GameShark: 800CFCFC
-- MainRAM:   0CFCFC
-- Significado: modificador de super rapid fire

-- GameShark: 800CFD98
-- MainRAM:   0CFD98
-- Significado: uma das variáveis usadas pelo Walk Through Walls

## Camera

-- GameShark: 800CFBAA
-- MainRAM:   0CFBAA
-- Significado: Camera Scenery RAM Modifier

## Special modes

-- GameShark: 800CFB2C
-- MainRAM:   0CFB2C
-- Significado: seletor utilizado por modos especiais/menu

0048 = 4th Survivor
0049 = Tofu Survivor

## Quick access

-- GameShark: 800D5BB8
-- MainRAM:   0D5BB8
-- Significado: comando usado pelos cheats de acesso rápido

0001 = Chest
0002 = Item
0003 = Map

## Timer

-- GameShark: 800D47EA
-- MainRAM:   0D47EA
-- Significado documentado: valor utilizado para parar o clock do último boss

800D47EA 012C

## Events flags

-- MainRAM:
0D47E6
0D47E8
0D47EA
0D47EC
0D47EE
0D47F0
0D47F2
0D47F4
0D47F6
0D47F8
0D47FA
0D47FC
0D47FE
0D4800
0D4802

## Random

-- GameShark: 300D41E9
-- MainRAM:   0D41E9
-- Significado: campo secundário utilizado pelo Quick Item