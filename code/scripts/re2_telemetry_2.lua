-- ==========================================
-- Resident Evil 2 - Telemetria básica
-- SLUS-00748 (Leon Disc)
-- ==========================================

---@diagnostic disable: undefined-global

-- Domínio da RAM do PS1 no BizHawk
local DOMAIN = "MainRAM"


local MemoryMap = {
    Player = {
        InScreen      = 0x0CFD42,
        ModelTexType  = 0x0CFD43,
        MoveNo        = 0x0CFD44,
        MoveCnt       = 0x0CFD45,
        HokanFlg      = 0x0CFD46,
        MplayFlg      = 0x0CFD47,
        RootCkCnt     = 0x0CFD48,
        DLifeU        = 0x0CFD49,
        DLifeC        = 0x0CFD4A,
        DLifeD        = 0x0CFD4B,
        StatusFlg     = 0x0CFD4C,
        Life          = 0x0CFD4E,
        Timer0        = 0x0CFD50,
        Timer1        = 0x0CFD52,
        Fpos_X        = 0x0CFD54,
        Fpos_Y        = 0x0CFD56,
        Fpos_Z        = 0x0CFD58,
        MaxLife       = 0x0CFD5A,
        BasePos_X     = 0x0CFD5C,
        BasePos_Y     = 0x0CFD5E,
        BasePos_Z     = 0x0CFD60,
        DamageFlg     = 0x0CFDC8,
        DamageNo      = 0x0CFDCA,
        DamageCnt     = 0x0CFDCB,
    },
    Location = {
        Stage         = 0x0D481C,
        Room          = 0x0D481E,
        CutNo         = 0x0D4820,
        RoomNoOld     = 0x0D4822,
        CutNoOld      = 0x0D4824,
        CameraScenery = 0x0CFBAA,
    },
    SaveData = {
        PlayerLife    = 0x0D46BE,
        Pos_X         = 0x0D46C6,
        Pos_Y         = 0x0D46C8,
        Pos_Z         = 0x0D46CA,
    },
    Inventory = {
        BaseSlot      = 0x0D4A3C,
        LighterSlot   = 0x0D4A64,
        LighterQty    = 0x0D4A65,
        BackpackState = 0x0D48C0,
    },
    Chest = {
        BaseSlot      = 0x0D4A68,
    },
    EventFlags = {
        Start         = 0x0D482E,
        End           = 0x0D4926,
    },
    Menu = {
        ScreenStatus  = 0x0CFBD8,
        MainRtn       = 0x0D5BF0,
        SubRtn0       = 0x0D5BF1,
        SubRtn1       = 0x0D5BF2,
        SubRtn2       = 0x0D5BF3,
        EquipItemNo   = 0x0D5BF8,
        IcursolMain   = 0x0D5BFC,
        Mcursol0      = 0x0D5BFE,
        Mcursol1      = 0x0D5BFF,
        StType        = 0x0D5C00,
        FSelBook      = 0x0D5C01,
        FSelFile      = 0x0D5C02,
        FPageNo       = 0x0D5C03,
        ItemboxTpage  = 0x0D5C04,
        FReadChar     = 0x0D5C05,
        ExitFlg       = 0x0D5C06,
        FileFlg       = 0x0D5C09,
        MapNo         = 0x0D5C0A,
        IboxSel       = 0x0D5C14,
        QuickHelper   = 0x0D4231,
    },
    Enemies = {
        BasePointer   = 0x0CFE14,
        MaxCount      = 34,
    }
}

local DOMAIN = "MainRAM"

-- ============================================================================
-- 1. ESTRUTURA: PLAYER DATA
-- ============================================================================

function readPlayerIdentity(domain)
    domain = domain or DOMAIN
    return {
        InScreen     = memory.read_u8(MemoryMap.Player.InScreen, domain),
        ModelTexType = memory.read_u8(MemoryMap.Player.ModelTexType, domain),
    }
end

function readPlayerMovement(domain)
    domain = domain or DOMAIN
    return {
        MoveNo    = memory.read_u8(MemoryMap.Player.MoveNo, domain),
        MoveCnt   = memory.read_u8(MemoryMap.Player.MoveCnt, domain),
        HokanFlg  = memory.read_u8(MemoryMap.Player.HokanFlg, domain),
        MplayFlg  = memory.read_u8(MemoryMap.Player.MplayFlg, domain),
        RootCkCnt = memory.read_u8(MemoryMap.Player.RootCkCnt, domain),
    }
end

function readPlayerHealth(domain)
    domain = domain or DOMAIN
    return {
        Life    = memory.read_s16_le(MemoryMap.Player.Life, domain),
        MaxLife = memory.read_s16_le(MemoryMap.Player.MaxLife, domain),
        DLifeU  = memory.read_u8(MemoryMap.Player.DLifeU, domain),
        DLifeC  = memory.read_u8(MemoryMap.Player.DLifeC, domain),
        DLifeD  = memory.read_u8(MemoryMap.Player.DLifeD, domain),
    }
end

function readPlayerDamage(domain)
    domain = domain or DOMAIN
    return {
        DamageFlg = memory.read_u16_le(MemoryMap.Player.DamageFlg, domain),
        DamageNo  = memory.read_u8(MemoryMap.Player.DamageNo, domain),
        DamageCnt = memory.read_u8(MemoryMap.Player.DamageCnt, domain),
    }
end

function readPlayerState(domain)
    domain = domain or DOMAIN
    return {
        StatusFlg = memory.read_u16_le(MemoryMap.Player.StatusFlg, domain),
        Timer0    = memory.read_u16_le(MemoryMap.Player.Timer0, domain),
        Timer1    = memory.read_u16_le(MemoryMap.Player.Timer1, domain),
    }
end

function readPlayerPosition(domain)
    domain = domain or DOMAIN
    return {
        Fpos_X    = memory.read_s16_le(MemoryMap.Player.Fpos_X, domain),
        Fpos_Y    = memory.read_s16_le(MemoryMap.Player.Fpos_Y, domain),
        Fpos_Z    = memory.read_s16_le(MemoryMap.Player.Fpos_Z, domain),
        BasePos_X = memory.read_s16_le(MemoryMap.Player.BasePos_X, domain),
        BasePos_Y = memory.read_s16_le(MemoryMap.Player.BasePos_Y, domain),
        BasePos_Z = memory.read_s16_le(MemoryMap.Player.BasePos_Z, domain),
    }
end

function readPlayerData(domain)
    domain = domain or DOMAIN
    return {
        Identity = readPlayerIdentity(domain),
        Movement = readPlayerMovement(domain),
        Health   = readPlayerHealth(domain),
        Damage   = readPlayerDamage(domain),
        State    = readPlayerState(domain),
        Position = readPlayerPosition(domain),
    }
end

-- ============================================================================
-- 2. ESTRUTURA: SISTEMAS DO JOGO
-- ============================================================================

function readLocationData(domain)
    domain = domain or DOMAIN
    return {
        Stage         = memory.read_u16_le(MemoryMap.Location.Stage, domain),
        Room          = memory.read_u16_le(MemoryMap.Location.Room, domain),
        CutNo         = memory.read_u16_le(MemoryMap.Location.CutNo, domain),
        RoomNoOld     = memory.read_u16_le(MemoryMap.Location.RoomNoOld, domain),
        CutNoOld      = memory.read_u16_le(MemoryMap.Location.CutNoOld, domain),
        CameraScenery = memory.read_u16_le(MemoryMap.Location.CameraScenery, domain),
    }
end

function readSaveData(domain)
    domain = domain or DOMAIN
    return {
        PlayerLife = memory.read_s16_le(MemoryMap.SaveData.PlayerLife, domain),
        Pos_X      = memory.read_s16_le(MemoryMap.SaveData.Pos_X, domain),
        Pos_Y      = memory.read_s16_le(MemoryMap.SaveData.Pos_Y, domain),
        Pos_Z      = memory.read_s16_le(MemoryMap.SaveData.Pos_Z, domain),
    }
end

function readInventoryData(domain)
    domain = domain or DOMAIN
    local inv = {
        Slots = {},
        Lighter = {
            id  = memory.read_u8(MemoryMap.Inventory.LighterSlot, domain),
            qty = memory.read_u8(MemoryMap.Inventory.LighterQty, domain),
        },
        BackpackEquipped = memory.read_u16_le(MemoryMap.Inventory.BackpackState, domain),
    }

    for i = 1, 10 do
        local slotAddress = MemoryMap.Inventory.BaseSlot + ((i - 1) * 4)
        inv.Slots[i] = {
            id  = memory.read_u8(slotAddress, domain),
            qty = memory.read_u8(slotAddress + 1, domain),
        }
    end

    return inv
end

function readChestData(domain)
    domain = domain or DOMAIN
    local chest = {}

    for i = 1, 63 do
        local slotAddress = MemoryMap.Chest.BaseSlot + ((i - 1) * 4)
        chest[i] = {
            id  = memory.read_u8(slotAddress, domain),
            qty = memory.read_u8(slotAddress + 1, domain),
        }
    end

    return chest
end

function readEventFlags(domain)
    domain = domain or DOMAIN
    local flags = {}
    local index = 1

    for addr = MemoryMap.EventFlags.Start, MemoryMap.EventFlags.End, 2 do
        flags[index] = memory.read_u16_le(addr, domain)
        index = index + 1
    end

    return flags
end

function readMenuData(domain)
    domain = domain or DOMAIN
    return {
        ScreenStatus = memory.read_u16_le(MemoryMap.Menu.ScreenStatus, domain),
        MainRtn      = memory.read_u8(MemoryMap.Menu.MainRtn, domain),
        SubRtn0      = memory.read_u8(MemoryMap.Menu.SubRtn0, domain),
        SubRtn1      = memory.read_u8(MemoryMap.Menu.SubRtn1, domain),
        SubRtn2      = memory.read_u8(MemoryMap.Menu.SubRtn2, domain),
        EquipItemNo  = memory.read_u8(MemoryMap.Menu.EquipItemNo, domain),
        IcursolMain  = memory.read_u8(MemoryMap.Menu.IcursolMain, domain),
        Mcursol0     = memory.read_u8(MemoryMap.Menu.Mcursol0, domain),
        Mcursol1     = memory.read_u8(MemoryMap.Menu.Mcursol1, domain),
        StType       = memory.read_u8(MemoryMap.Menu.StType, domain),
        FSelBook     = memory.read_u8(MemoryMap.Menu.FSelBook, domain),
        FSelFile     = memory.read_u8(MemoryMap.Menu.FSelFile, domain),
        FPageNo      = memory.read_u8(MemoryMap.Menu.FPageNo, domain),
        ItemboxTpage = memory.read_u8(MemoryMap.Menu.ItemboxTpage, domain),
        FReadChar    = memory.read_u8(MemoryMap.Menu.FReadChar, domain),
        ExitFlg      = memory.read_u8(MemoryMap.Menu.ExitFlg, domain),
        FileFlg      = memory.read_u8(MemoryMap.Menu.FileFlg, domain),
        MapNo        = memory.read_u8(MemoryMap.Menu.MapNo, domain),
        IboxSel      = memory.read_u8(MemoryMap.Menu.IboxSel, domain),
        QuickHelper  = memory.read_u8(MemoryMap.Menu.QuickHelper, domain),
    }
end

function readEnemyData(domain)
    domain = domain or DOMAIN
    local enemies = {}

    for i = 0, MemoryMap.Enemies.MaxCount - 1 do
        local ptrAddress = MemoryMap.Enemies.BasePointer + (i * 4)
        local enemyPtr = memory.read_u32_le(ptrAddress, domain)

        if enemyPtr ~= 0 then
            local ramOffset = bit.band(enemyPtr, 0x00FFFFFF)
            enemies[i] = {
                Pointer   = enemyPtr,
                RamOffset = ramOffset,
            }
        end
    end

    return enemies
end

function readGameData(domain)
    domain = domain or DOMAIN
    return {
        Player    = readPlayerData(domain),
        Enemies   = readEnemyData(domain),
        Location  = readLocationData(domain),
        SaveData  = readSaveData(domain),
        Inventory = readInventoryData(domain),
        Chest     = readChestData(domain),
        Flags     = readEventFlags(domain),
        Menu      = readMenuData(domain),
    }
end

-- ============================================================================
-- LOOP PRINCIPAL DO BIZHAWK (Com todas as leituras e exibição em colunas)
-- ============================================================================

while true do
    -- Leitura de todas as estruturas solicitadas
    local frame         = emu.framecount()
    local health        = readPlayerHealth(DOMAIN)
    local position      = readPlayerPosition(DOMAIN)
    local damage        = readPlayerDamage(DOMAIN)
    local state         = readPlayerState(DOMAIN)
    local identity      = readPlayerIdentity(DOMAIN)
    local movement      = readPlayerMovement(DOMAIN)
    local location      = readLocationData(DOMAIN)
    local saveData      = readSaveData(DOMAIN)
    local inventory     = readInventoryData(DOMAIN)
    local chest         = readChestData(DOMAIN)
    local flags         = readEventFlags(DOMAIN)
    local menu          = readMenuData(DOMAIN)
    local enemies       = readEnemyData(DOMAIN)

    -- Conta quantos itens preenchidos existem no inventário e no baú para exibir resumo
    local invCount = 0
    for i = 1, #inventory.Slots do
        if inventory.Slots[i].id ~= 0 then invCount = invCount + 1 end
    end

    local enemyCount = 0
    for _ in pairs(enemies) do enemyCount = enemyCount + 1 end

    local step = 14

    -- --- COLUNA ESQUERDA (Player & Localização) ---
    local xL = 10
    local yL = 10

    gui.text(xL, yL, "=== RE2 SLUS-00748 TELEMETRIA ==="); yL = yL + step
    gui.text(xL, yL, string.format("Frame: %d", frame)); yL = yL + step
    gui.text(xL, yL, string.format("Stage: %d | Room: %d | Cut: %d", location.Stage, location.Room, location.CutNo)); yL = yL + step
    
    gui.text(xL, yL, "-- PLAYER HEALTH & POS --"); yL = yL + step
    gui.text(xL, yL, string.format("Life: %d / %d (U:%d C:%d D:%d)", health.Life, health.MaxLife, health.DLifeU, health.DLifeC, health.DLifeD)); yL = yL + step
    gui.text(xL, yL, string.format("Pos X:%d Y:%d Z:%d", position.Fpos_X, position.Fpos_Y, position.Fpos_Z)); yL = yL + step
    gui.text(xL, yL, string.format("StatusFlg: 0x%X | Timer0: %d", state.StatusFlg, state.Timer0)); yL = yL + step
    gui.text(xL, yL, string.format("DamageFlg: %d | No: %d", damage.DamageFlg, damage.DamageNo)); yL = yL + step

    gui.text(xL, yL, "-- INVENTORY & ITEMS --"); yL = yL + step
    gui.text(xL, yL, string.format("Itens no Inventario: %d / 10", invCount)); yL = yL + step
    gui.text(xL, yL, string.format("Lighter ID: %d | Qty: %d", inventory.Lighter.id, inventory.Lighter.qty)); yL = yL + step

    -- --- COLUNA DIREITA (Menu, Flags & Inimigos) ---
    local xR = 260
    local yR = 10

    gui.text(xR, yR, "=== SISTEMAS & MENU ==="); yR = yR + step
    gui.text(xR, yR, string.format("ScreenStatus: 0x%X", menu.ScreenStatus)); yR = yR + step
    gui.text(xR, yR, string.format("MainRtn: %d | SubRtn: %d,%d,%d", menu.MainRtn, menu.SubRtn0, menu.SubRtn1, menu.SubRtn2)); yR = yR + step
    gui.text(xR, yR, string.format("EquipItemNo: %d | MapNo: %d", menu.EquipItemNo, menu.MapNo)); yR = yR + step
    gui.text(xR, yR, string.format("QuickHelper: %d | ExitFlg: %d", menu.QuickHelper, menu.ExitFlg)); yR = yR + step

    gui.text(xR, yR, "-- EVENT FLAGS & ENEMY --"); yR = yR + step
    -- Exibe o valor da primeira flag de evento de exemplo e contagem de inimigos ativos
    local sampleFlag = flags[1] or 0
    gui.text(xR, yR, string.format("EventFlag[1]: 0x%X", sampleFlag)); yR = yR + step
    gui.text(xR, yR, string.format("Inimigos Ativos na Tela: %d", enemyCount)); yR = yR + step

    emu.frameadvance()
end