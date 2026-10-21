-- ==========================================
-- Resident Evil 2 - Telemetria Otimizada
-- SLUS-00748 (Leon Disc)
-- ==========================================

---@diagnostic disable: undefined-global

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

-- ============================================================================
-- FUNÇÕES DE LEITURA
-- ============================================================================

function readPlayerIdentity(domain)
    return {
        InScreen     = memory.read_u8(MemoryMap.Player.InScreen, domain),
        ModelTexType = memory.read_u8(MemoryMap.Player.ModelTexType, domain),
    }
end

function readPlayerMovement(domain)
    return {
        MoveNo    = memory.read_u8(MemoryMap.Player.MoveNo, domain),
        MoveCnt   = memory.read_u8(MemoryMap.Player.MoveCnt, domain),
        HokanFlg  = memory.read_u8(MemoryMap.Player.HokanFlg, domain),
        MplayFlg  = memory.read_u8(MemoryMap.Player.MplayFlg, domain),
        RootCkCnt = memory.read_u8(MemoryMap.Player.RootCkCnt, domain),
    }
end

function readPlayerHealth(domain)
    return {
        Life    = memory.read_s16_le(MemoryMap.Player.Life, domain),
        MaxLife = memory.read_s16_le(MemoryMap.Player.MaxLife, domain),
        DLifeU  = memory.read_u8(MemoryMap.Player.DLifeU, domain),
        DLifeC  = memory.read_u8(MemoryMap.Player.DLifeC, domain),
        DLifeD  = memory.read_u8(MemoryMap.Player.DLifeD, domain),
    }
end

function readPlayerDamage(domain)
    return {
        DamageFlg = memory.read_u16_le(MemoryMap.Player.DamageFlg, domain),
        DamageNo  = memory.read_u8(MemoryMap.Player.DamageNo, domain),
        DamageCnt = memory.read_u8(MemoryMap.Player.DamageCnt, domain),
    }
end

function readPlayerState(domain)
    return {
        StatusFlg = memory.read_u16_le(MemoryMap.Player.StatusFlg, domain),
        Timer0    = memory.read_u16_le(MemoryMap.Player.Timer0, domain),
        Timer1    = memory.read_u16_le(MemoryMap.Player.Timer1, domain),
    }
end

function readPlayerPosition(domain)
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
    return {
        Identity = readPlayerIdentity(domain),
        Movement = readPlayerMovement(domain),
        Health   = readPlayerHealth(domain),
        Damage   = readPlayerDamage(domain),
        State    = readPlayerState(domain),
        Position = readPlayerPosition(domain),
    }
end

function readLocationData(domain)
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
    return {
        PlayerLife = memory.read_s16_le(MemoryMap.SaveData.PlayerLife, domain),
        Pos_X      = memory.read_s16_le(MemoryMap.SaveData.Pos_X, domain),
        Pos_Y      = memory.read_s16_le(MemoryMap.SaveData.Pos_Y, domain),
        Pos_Z      = memory.read_s16_le(MemoryMap.SaveData.Pos_Z, domain),
    }
end

function readInventoryData(domain)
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
    local flags = {}
    local index = 1
    for addr = MemoryMap.EventFlags.Start, MemoryMap.EventFlags.End, 2 do
        flags[index] = memory.read_u16_le(addr, domain)
        index = index + 1
    end
    return flags
end

function readMenuData(domain)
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
-- LOOP PRINCIPAL (LEITURA ÚNICA E LEVE)
-- ============================================================================

local activePage = 1
local gameData = nil

while true do
    local frame = emu.framecount()

    -- Troca de abas (suporta versões diferentes da API de input do BizHawk)
    if input then
        local keys = input.get()
        if keys["1"] or keys["Number1"] or keys["WMK_1"] then activePage = 1 end
        if keys["2"] or keys["Number2"] or keys["WMK_2"] then activePage = 2 end
        if keys["3"] or keys["Number3"] or keys["WMK_3"] then activePage = 3 end
        if keys["4"] or keys["Number4"] or keys["WMK_4"] then activePage = 4 end
        if keys["5"] or keys["Number5"] or keys["WMK_5"] then activePage = 5 end
    end

    -- Atualiza a leitura completa 1 vez a cada 10 frames para EVITAR TRAVAMENTOS/CRASHES
    if gameData == nil or (frame % 10 == 0) then
        gameData = readGameData(DOMAIN)
    end

    local x = 5
    local y = 5
    local step = 11

    gui.text(x, y, string.format("Frame: %d | Aba: [%d/5] (Pressione 1-5)", frame, activePage))
    y = y + step + 2

    -- 1. PLAYER DATA
    if activePage == 1 then
        local p = gameData.Player
        gui.text(x, y, "=== 1. PLAYER DATA ==="); y = y + step
        gui.text(x, y, string.format("InScreen: %d | ModelTexType: %d", p.Identity.InScreen, p.Identity.ModelTexType)); y = y + step
        gui.text(x, y, string.format("MoveNo: %d | MoveCnt: %d | HokanFlg: %d", p.Movement.MoveNo, p.Movement.MoveCnt, p.Movement.HokanFlg)); y = y + step
        gui.text(x, y, string.format("MplayFlg: %d | RootCkCnt: %d", p.Movement.MplayFlg, p.Movement.RootCkCnt)); y = y + step
        gui.text(x, y, string.format("Life: %d / %d", p.Health.Life, p.Health.MaxLife)); y = y + step
        gui.text(x, y, string.format("DLifeU: %d | DLifeC: %d | DLifeD: %d", p.Health.DLifeU, p.Health.DLifeC, p.Health.DLifeD)); y = y + step
        gui.text(x, y, string.format("DamageFlg: %d | DamageNo: %d | DamageCnt: %d", p.Damage.DamageFlg, p.Damage.DamageNo, p.Damage.DamageCnt)); y = y + step
        gui.text(x, y, string.format("StatusFlg: %d | Timer0: %d | Timer1: %d", p.State.StatusFlg, p.State.Timer0, p.State.Timer1)); y = y + step
        gui.text(x, y, string.format("Fpos X: %d | Y: %d | Z: %d", p.Position.Fpos_X, p.Position.Fpos_Y, p.Position.Fpos_Z)); y = y + step
        gui.text(x, y, string.format("BasePos X: %d | Y: %d | Z: %d", p.Position.BasePos_X, p.Position.BasePos_Y, p.Position.BasePos_Z)); y = y + step

    -- 2. MENU DATA
    elseif activePage == 2 then
        local m = gameData.Menu
        gui.text(x, y, "=== 2. MENU DATA ==="); y = y + step
        gui.text(x, y, string.format("ScreenStatus: %d | MainRtn: %d", m.ScreenStatus, m.MainRtn)); y = y + step
        gui.text(x, y, string.format("SubRtn0: %d | SubRtn1: %d | SubRtn2: %d", m.SubRtn0, m.SubRtn1, m.SubRtn2)); y = y + step
        gui.text(x, y, string.format("EquipItemNo: %d | IcursolMain: %d", m.EquipItemNo, m.IcursolMain)); y = y + step
        gui.text(x, y, string.format("Mcursol0: %d | Mcursol1: %d | StType: %d", m.Mcursol0, m.Mcursol1, m.StType)); y = y + step
        gui.text(x, y, string.format("FSelBook: %d | FSelFile: %d | FPageNo: %d", m.FSelBook, m.FSelFile, m.FPageNo)); y = y + step
        gui.text(x, y, string.format("ItemboxTpage: %d | FReadChar: %d", m.ItemboxTpage, m.FReadChar)); y = y + step
        gui.text(x, y, string.format("ExitFlg: %d | FileFlg: %d | MapNo: %d", m.ExitFlg, m.FileFlg, m.MapNo)); y = y + step
        gui.text(x, y, string.format("IboxSel: %d | QuickHelper: %d", m.IboxSel, m.QuickHelper)); y = y + step

    -- 3. LOCATION & SAVE DATA
    elseif activePage == 3 then
        local loc = gameData.Location
        local s = gameData.SaveData
        gui.text(x, y, "=== 3. LOCATION & SAVE DATA ==="); y = y + step
        gui.text(x, y, string.format("Stage: %d | Room: %d | CutNo: %d", loc.Stage, loc.Room, loc.CutNo)); y = y + step
        gui.text(x, y, string.format("RoomNoOld: %d | CutNoOld: %d", loc.RoomNoOld, loc.CutNoOld)); y = y + step
        gui.text(x, y, string.format("CameraScenery: %d", loc.CameraScenery)); y = y + step
        y = y + step
        gui.text(x, y, "--- SAVE DATA ---"); y = y + step
        gui.text(x, y, string.format("Save PlayerLife: %d", s.PlayerLife)); y = y + step
        gui.text(x, y, string.format("Save Pos X: %d | Y: %d | Z: %d", s.Pos_X, s.Pos_Y, s.Pos_Z)); y = y + step

    -- 4. INVENTORY & CHEST
    elseif activePage == 4 then
        local inv = gameData.Inventory
        gui.text(x, y, "=== 4. INVENTORY & CHEST ==="); y = y + step
        gui.text(x, y, string.format("BackpackState: %d", inv.BackpackEquipped)); y = y + step
        gui.text(x, y, string.format("Lighter -> ID: %d | Qty: %d", inv.Lighter.id, inv.Lighter.qty)); y = y + step
        y = y + 2
        for i = 1, 10 do
            local slot = inv.Slots[i]
            gui.text(x, y, string.format("Inv Slot %02d -> ID: %3d | Qty: %3d", i, slot.id, slot.qty))
            y = y + step
        end

    -- 5. FLAGS & ENEMIES
    elseif activePage == 5 then
        gui.text(x, y, "=== 5. FLAGS & ENEMIES ==="); y = y + step
        gui.text(x, y, "--- Primeiras 8 Event Flags ---"); y = y + step
        for i = 1, math.min(8, #gameData.Flags) do
            gui.text(x, y, string.format("Flag[%02d]: 0x%04X", i, gameData.Flags[i]))
            y = y + step
        end
        y = y + 2
        gui.text(x, y, "--- Inimigos na RAM ---"); y = y + step
        local count = 0
        for slotIdx, enemy in pairs(gameData.Enemies) do
            if count < 5 then
                gui.text(x, y, string.format("Enemy Slot %02d -> Ptr: 0x%X | Offset: 0x%X", slotIdx, enemy.Pointer, enemy.RamOffset))
                y = y + step
                count = count + 1
            end
        end
        if count == 0 then
            gui.text(x, y, "Nenhum inimigo ativo na tela.")
        end
    end

    emu.frameadvance()
end