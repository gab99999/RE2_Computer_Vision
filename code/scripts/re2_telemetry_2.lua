-- ==========================================
-- Resident Evil 2 - Telemetria básica
-- SLUS-00592 (Leon Disc)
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
-- LOOP PRINCIPAL DO BIZHAWK
-- ============================================================================

while true do
    local frame = emu.framecount()
    local menu = readMenuData(DOMAIN)

    gui.text(10, 10, "=== RE2 MENU TELEMETRY ===")

    local y = 25
    local lineHeight = 16

    gui.text(10, y, "Frame: " .. frame);  y = y + lineHeight

    gui.text(10, y, "ScreenStatus: " .. menu.ScreenStatus);  y = y + lineHeight
    gui.text(10, y, "MainRtn: "      .. menu.MainRtn);       y = y + lineHeight
    gui.text(10, y, "SubRtn0: "      .. menu.SubRtn0);       y = y + lineHeight
    gui.text(10, y, "SubRtn1: "      .. menu.SubRtn1);       y = y + lineHeight
    gui.text(10, y, "SubRtn2: "      .. menu.SubRtn2);       y = y + lineHeight
    gui.text(10, y, "EquipItemNo: "  .. menu.EquipItemNo);   y = y + lineHeight
    gui.text(10, y, "IcursolMain: "  .. menu.IcursolMain);   y = y + lineHeight
    gui.text(10, y, "Mcursol0: "     .. menu.Mcursol0);      y = y + lineHeight
    gui.text(10, y, "Mcursol1: "     .. menu.Mcursol1);      y = y + lineHeight
    gui.text(10, y, "StType: "       .. menu.StType);        y = y + lineHeight
    gui.text(10, y, "FSelBook: "     .. menu.FSelBook);      y = y + lineHeight
    gui.text(10, y, "FSelFile: "     .. menu.FSelFile);      y = y + lineHeight
    gui.text(10, y, "FPageNo: "      .. menu.FPageNo);       y = y + lineHeight
    gui.text(10, y, "ItemboxTpage: " .. menu.ItemboxTpage);  y = y + lineHeight
    gui.text(10, y, "FReadChar: "    .. menu.FReadChar);     y = y + lineHeight
    gui.text(10, y, "ExitFlg: "      .. menu.ExitFlg);       y = y + lineHeight
    gui.text(10, y, "FileFlg: "      .. menu.FileFlg);       y = y + lineHeight
    gui.text(10, y, "MapNo: "        .. menu.MapNo);         y = y + lineHeight
    gui.text(10, y, "IboxSel: "      .. menu.IboxSel);       y = y + lineHeight
    gui.text(10, y, "QuickHelper: "  .. menu.QuickHelper);   y = y + lineHeight

    emu.frameadvance()
end