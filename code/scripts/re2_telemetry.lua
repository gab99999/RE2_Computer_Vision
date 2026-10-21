-- ==========================================
-- Resident Evil 2 - Telemetria básica
-- SLUS-00748 (Leon Disc)
-- ==========================================

---@diagnostic disable: undefined-global

-- Domínio da RAM do PS1 no BizHawk
local DOMAIN = "MainRAM"

local MemoryMap = {

    -- ==========================================
    -- PLAYER & CHARACTER STATE
    -- ==========================================
    Player = {
        HP = 0x0CFD4E,                 -- Leon's current HP / health
        Condition = 0x0CFE10,          -- Leon's condition ("Always Fine" status)
        CharacterModifier = 0x0D482C,  -- Character selector: 0x0000 = Leon Normal, 0x0002 = Leon Sidepack, 0x000C = Hunk, 0x000D = Tofu, 0x000E = Ada
        BackpackState = 0x0D48C0,      -- Backpack/Sidepack state (0x0001 = Equipped)
        
        -- Engine: G.Player structure
        StructBase = 0x0CFBF8,         -- Start of G.Player structure
        Pos_X = 0x0CFC30,              -- Position X
        Pos_Y = 0x0CFC34,              -- Position Y
        Pos_Z = 0x0CFC38,              -- Position Z
        CDir_X = 0x0CFC6C,             -- Direction vector X
        CDir_Y = 0x0CFC6E,             -- Direction vector Y
        CDir_Z = 0x0CFC70,             -- Direction vector Z
        FloorNo = 0x0CFCFE,            -- Current floor index

        -- =========================================================================
        -- PLAYER STATE / ACTIONS DOCUMENTATION
        -- =========================================================================

        -- 0x0CFD42 | 1 Byte (u8) | State related to player presence on screen/camera.
        InScreen = 0x0CFD42,

        -- 0x0CFD43 | 1 Byte (u8) | Model texture type used by the character.
        ModelTexType = 0x0CFD43,

        -- 0x0CFD44 | 1 Byte (u8) | Current action/movement animation ID.
        MoveNo = 0x0CFD44,

        -- 0x0CFD45 | 1 Byte (u8) | Progress counter for the current MoveNo action.
        MoveCnt = 0x0CFD45,

        -- 0x0CFD46 | 1 Byte (u8) | Interpolation/movement flag (e.g., initialized to 7 at move start).
        HokanFlg = 0x0CFD46,

        -- 0x0CFD47 | 1 Byte (u8) | Animation playback flag (initialized to 0 in move routines).
        MplayFlg = 0x0CFD47,

        -- 0x0CFD48 | 1 Byte (u8) | Root collision/position check counter.
        RootCkCnt = 0x0CFD48,

        -- 0x0CFD49 | 1 Byte (u8) | Internal damage/life layer U.
        DLifeU = 0x0CFD49,

        -- 0x0CFD4A | 1 Byte (u8) | Internal damage/life layer C.
        DLifeC = 0x0CFD4A,

        -- 0x0CFD4B | 1 Byte (u8) | Internal damage/life layer D.
        DLifeD = 0x0CFD4B,

        -- 0x0CFD4C | 2 Bytes (u16_le) | Bitmask status flags representing character internal states.
        StatusFlg = 0x0CFD4C,

        -- 0x0CFD4E | 2 Bytes (s16_le) | Player's current health / HP.
        Life = 0x0CFD4E,

        -- 0x0CFD50 | 2 Bytes (u16_le) | Internal timer 0 associated with player state.
        Timer0 = 0x0CFD50,

        -- 0x0CFD52 | 2 Bytes (u16_le) | Internal timer 1 associated with player state.
        Timer1 = 0x0CFD52,

        -- 0x0CFD54 | 2 Bytes (s16_le) | Reference / Future Position X.
        Fpos_X = 0x0CFD54,

        -- 0x0CFD56 | 2 Bytes (s16_le) | Reference / Future Position Y.
        Fpos_Y = 0x0CFD56,

        -- 0x0CFD58 | 2 Bytes (s16_le) | Reference / Future Position Z.
        Fpos_Z = 0x0CFD58,

        -- 0x0CFD5A | 2 Bytes (s16_le) | Player's maximum health / Max HP.
        MaxLife = 0x0CFD5A,

        -- 0x0CFD5C | 2 Bytes (s16_le) | Base reference Position X.
        BasePos_X = 0x0CFD5C,

        -- 0x0CFD5E | 2 Bytes (s16_le) | Base reference Position Y.
        BasePos_Y = 0x0CFD5E,

        -- 0x0CFD60 | 2 Bytes (s16_le) | Base reference Position Z.
        BasePos_Z = 0x0CFD60,

        -- 0x0CFDC8 | 2 Bytes (u16_le) | Damage received bitmask (USHORT).
        DamageFlg = 0x0CFDC8,

        -- 0x0CFDCA | 1 Byte (u8) | Current damage type/number being processed.
        DamageNo = 0x0CFDCA,

        -- 0x0CFDCB | 1 Byte (u8) | Counter related to damage processing.
        DamageCnt = 0x0CFDCB,
    },

    -- ==========================================
    -- SAVE DATA & LOCATION
    -- ==========================================
    Location = {
        Stage = 0x0D481C,             -- SaveData.Stage_no
        Room = 0x0D481E,              -- SaveData.Room_no
        CutNo = 0x0D4820,             -- SaveData.Cut_no
        RoomNoOld = 0x0D4822,         -- SaveData.Room_no_old
        CutNoOld = 0x0D4824,          -- SaveData.Cut_no_old
    },

    SaveData = {
        PlayerLife = 0x0D46BE,        -- Saved player HP
        Pos_X = 0x0D46C6,             -- Saved position X
        Pos_Y = 0x0D46C8,             -- Saved position Y
        Pos_Z = 0x0D46CA,             -- Saved position Z
    },

    -- ==========================================
    -- INVENTORY (Player Slots & Quantities)
    -- ==========================================
    Inventory = {
        Slots = {
            [1]  = 0x0D4A3C,
            [2]  = 0x0D4A40,
            [3]  = 0x0D4A44,
            [4]  = 0x0D4A48,
            [5]  = 0x0D4A4C,
            [6]  = 0x0D4A50,
            [7]  = 0x0D4A54,
            [8]  = 0x0D4A58,
            [9]  = 0x0D4A5C,           -- Requires Backpack
            [10] = 0x0D4A60,           -- Requires Backpack
            Lighter = 0x0D4A64,        -- Special Lighter slot
        },
        Quantities = {
            [1]  = 0x0D4A3D,
            [2]  = 0x0D4A41,
            [3]  = 0x0D4A45,
            [4]  = 0x0D4A49,
            [5]  = 0x0D4A4D,
            [6]  = 0x0D4A51,
            [7]  = 0x0D4A55,
            [8]  = 0x0D4A59,
            [9]  = 0x0D4A5D,
            [10] = 0x0D4A61,
            Lighter = 0x0D4A65,
        },
    },

    -- ==========================================
    -- ITEM CHEST (ITEM BOX)
    -- ==========================================
    Chest = {
        BaseAddress = 0x0D4A68,        -- Slot 1 base address (4 bytes per slot, up to slot 64 @ 0x0D4B60)
        SlotCount = 64,
        Slots = {
            [1]  = 0x0D4A68, [2]  = 0x0D4A6C, [3]  = 0x0D4A70, [4]  = 0x0D4A74,
            [5]  = 0x0D4A78, [6]  = 0x0D4A7C, [7]  = 0x0D4A80, [8]  = 0x0D4A84,
            [9]  = 0x0D4A88, [10] = 0x0D4A8C, [11] = 0x0D4A90, [12] = 0x0D4A94,
            [13] = 0x0D4A98, [14] = 0x0D4A9C, [15] = 0x0D4AA0, [16] = 0x0D4AA4,
            [17] = 0x0D4AA8, [18] = 0x0D4AAC, [19] = 0x0D4AB0, [20] = 0x0D4AB4,
            [21] = 0x0D4AB8, [22] = 0x0D4ABC, [23] = 0x0D4AC0, [24] = 0x0D4AC4,
            [25] = 0x0D4AC8, [26] = 0x0D4ACC, [27] = 0x0D4AD0, [28] = 0x0D4AD4,
            [29] = 0x0D4AD8, [30] = 0x0D4ADC, [31] = 0x0D4AE0, [32] = 0x0D4AE4,
            [33] = 0x0D4AE8, [34] = 0x0D4AEC, [35] = 0x0D4AF0, [36] = 0x0D4AF4,
            [37] = 0x0D4AF8, [38] = 0x0D4AFC, [39] = 0x0D4B00, [40] = 0x0D4B04,
            [41] = 0x0D4B08, [42] = 0x0D4B0C, [43] = 0x0D4B10, [44] = 0x0D4B14,
            [45] = 0x0D4B18, [46] = 0x0D4B1C, [47] = 0x0D4B20, [48] = 0x0D4B24,
            [49] = 0x0D4B28, [50] = 0x0D4B2C, [51] = 0x0D4B30, [52] = 0x0D4B34,
            [53] = 0x0D4B38, [54] = 0x0D4B3C, [55] = 0x0D4B40, [56] = 0x0D4B44,
            [57] = 0x0D4B48, [58] = 0x0D4B4C, [59] = 0x0D4B50, [60] = 0x0D4B54,
            [61] = 0x0D4B58, [62] = 0x0D4B5C, [63] = 0x0D4B60, [64] = 0x0D4B64,
        },
    },

    -- ==========================================
    -- FILES / DOCUMENTS
    -- ==========================================
    Files = {
        BaseAddress = 0x0D4B68,        -- File 1 base address (1 byte per file, up to File 24)
        SlotCount = 24,
        Slots = {
            [1]  = 0x0D4B68, [2]  = 0x0D4B69, [3]  = 0x0D4B6A, [4]  = 0x0D4B6B,
            [5]  = 0x0D4B6C, [6]  = 0x0D4B6D, [7]  = 0x0D4B6E, [8]  = 0x0D4B6F,
            [9]  = 0x0D4B70, [10] = 0x0D4B71, [11] = 0x0D4B72, [12] = 0x0D4B73,
            [13] = 0x0D4B74, [14] = 0x0D4B75, [15] = 0x0D4B76, [16] = 0x0D4B77,
            [17] = 0x0D4B78, [18] = 0x0D4B79, [19] = 0x0D4B7A, [20] = 0x0D4B7B,
            [21] = 0x0D4B7C, [22] = 0x0D4B7D, [23] = 0x0D4B7E, [24] = 0x0D4B7F,
        },
    },

    -- ==========================================
    -- CHEATS & MODES
    -- ==========================================
    InfiniteAmmo = {
        Word1 = 0x0D46CC,              -- Activation: 0xFF00 | Deactivation: 0x2000
        Word2 = 0x0D46CE,              -- Activation: 0xFFFF | Deactivation: 0x0000
    },

    Camera = {
        SceneryRamModifier = 0x0CFBAA, -- Needs testing on Leon A
    },

    SpecialModes = {
        ModeSelector = 0x0CFB74,       -- 0x0048 = 4th Survivor, 0x0049 = Tofu Survivor
        ExtremeBattle = 0x0CFB98,      -- 0x0200 = Unlock all characters & levels
    },

    Scenario = {
        StartOn2ndScenario = 0x0CFBDB, -- Value: 0x0040 (Start 2nd Scenario from New Game)
    },

    QuickAccess = {
        Command = 0x0D5C00,            -- 0x0001 = Chest, 0x0002 = Item, 0x0003 = Map
        Helper = 0x0D4231,             -- Quick Item Access Helper (Not RNG)
    },

    TimerLastBoss = {
        StopClockAddress = 0x0D4832,   -- Value: 0x012C (Stops clock when fighting final boss)
    },

    EventFlags = {
        Start = 0x0D482E,              -- Region start address
        End = 0x0D4926,                -- Region end address
        Step = 0x02,                   -- 16-bit values
    },

    -- ==========================================
    -- GLOBAL ENGINE STRUCTURES
    -- ==========================================
    GlobalEngine = {
        GPadd1 = 0x0CE304,             -- Controller 1 state
        GPadd1Trg = 0x0CE306,          -- Controller 1 trigger
        GRandom = 0x0CE318,            -- Engine RNG state
        GPPlEmdTop = 0x0CE31C,
        GPRoom = 0x0CE324,
        GPFreeWork = 0x0CE32C,
        GPEm = 0x0CE330,
        GPlayer = 0x0CFBF8,            -- Player structure pointer
    },

    -- ==========================================
    -- ENEMIES (pEnemy Pointers & Offsets)
    -- ==========================================
    Enemies = {
        BasePointer = 0x0CFE14,        -- G.pEnemy[0] (Index 0 to 33, Step: index * 4)
        MaxCount = 34,
        Offsets = {
            Id = 0x08,
            Pos_X = 0x38,
            Pos_Y = 0x3C,
            Pos_Z = 0x40,
            CDir_X = 0x74,
            CDir_Y = 0x76,
            CDir_Z = 0x78,
            MoveNo = 0x40,             -- Move_no offset inside Enemy_WORK struct
            Life = 0x156,              -- Enemy HP offset inside Enemy_WORK struct
        },
    },

    -- ==========================================
    -- SCREEN STATE & STATUS UI
    -- ==========================================
    Screen = {
        StatusFlg = 0x0CFBD8,          -- Mask STAT_STATUS_SCREEN = 0x00008000 (0 = Gameplay, 1 = Other/Menu)
    },

    StatusUI = {
        MainRtn = 0x0D5BF0,            -- Main status screen state machine stage
        SubRtn0 = 0x0D5BF1,            -- Substate 0
        SubRtn1 = 0x0D5BF2,            -- Substate 1
        SubRtn2 = 0x0D5BF3,            -- Substate 2
        EquipItemNo = 0x0D5BF8,        -- Equipped item slot index
        IcursolMain = 0x0D5BFC,        -- Main inventory cursor index
        Mcursol0 = 0x0D5BFE,           -- Status main menu cursor (e.g. 2 = inventory)
        Mcursol1 = 0x0D5BFF,           -- Secondary menu cursor
        StType = 0x0D5C00,             -- Status screen mode: 1 = Chest, 2 = Item/Inventory, 3 = Map
        FSelBook = 0x0D5C01,           -- Selected file book/category
        FSelFile = 0x0D5C02,           -- Selected file inside category
        FPageNo = 0x0D5C03,            -- Current page number of the selected file
        ItemboxTpage = 0x0D5C04,       -- Item box UI texture page state
        FReadChar = 0x0D5C05,          -- File read/display state
        ExitFlg = 0x0D5C06,            -- Menu exit process flag
        FileFlg = 0x0D5C09,            -- File system flag
        MapNo = 0x0D5C0A,              -- Selected map ID
        IboxSel = 0x0D5C14,            -- Item Box item selection cursor
    },
}





-- ============================================================================
-- 1. ESTRUTURA: PLAYER DATA
-- ============================================================================

--- Leitura de Identificação e Câmera do Jogador
--- @param domain string|nil
function readPlayerIdentity(domain)
    domain = domain or DOMAIN
    return {
        InScreen     = memory.read_u8(MemoryMap.Player.InScreen, domain),     -- Presença na tela/câmera
        ModelTexType = memory.read_u8(MemoryMap.Player.ModelTexType, domain), -- Tipo de textura/modelo
    }
end

--- Leitura do Movimento e Animação do Jogador
--- @param domain string|nil
function readPlayerMovement(domain)
    domain = domain or DOMAIN
    return {
        MoveNo    = memory.read_u8(MemoryMap.Player.MoveNo, domain),    -- Animação/movimento atual
        MoveCnt   = memory.read_u8(MemoryMap.Player.MoveCnt, domain),   -- Contador do movimento
        HokanFlg  = memory.read_u8(MemoryMap.Player.HokanFlg, domain),  -- Flag de interpolação/suavização
        MplayFlg  = memory.read_u8(MemoryMap.Player.MplayFlg, domain),  -- Flag de reprodução de animação
        RootCkCnt = memory.read_u8(MemoryMap.Player.RootCkCnt, domain), -- Contador de colisão/rota
    }
end

--- Leitura de Vida e Danos Internos do Jogador
--- @param domain string|nil
function readPlayerHealth(domain)
    domain = domain or DOMAIN
    return {
        Life    = memory.read_s16_le(MemoryMap.Player.Life, domain),    -- HP atual do jogador
        MaxLife = memory.read_s16_le(MemoryMap.Player.MaxLife, domain), -- HP máximo
        DLifeU  = memory.read_u8(MemoryMap.Player.DLifeU, domain),      -- Campo interno de processamento de vida/dano
        DLifeC  = memory.read_u8(MemoryMap.Player.DLifeC, domain),      -- Campo interno de processamento de vida/dano
        DLifeD  = memory.read_u8(MemoryMap.Player.DLifeD, domain),      -- Campo interno de processamento de vida/dano
    }
end

--- Leitura de Estados de Dano Processados pelo Jogador
--- @param domain string|nil
function readPlayerDamage(domain)
    domain = domain or DOMAIN
    return {
        DamageFlg = memory.read_u16_le(MemoryMap.Player.DamageFlg, domain), -- Bitmask de dano (USHORT)
        DamageNo  = memory.read_u8(MemoryMap.Player.DamageNo, domain),     -- Tipo do dano em processamento
        DamageCnt = memory.read_u8(MemoryMap.Player.DamageCnt, domain),    -- Contador do processamento de dano
    }
end

--- Leitura de Flags de Estado e Temporizadores Internos do Jogador
--- @param domain string|nil
function readPlayerState(domain)
    domain = domain or DOMAIN
    return {
        StatusFlg = memory.read_u16_le(MemoryMap.Player.StatusFlg, domain), -- Bitmask de estado
        Timer0    = memory.read_u16_le(MemoryMap.Player.Timer0, domain),    -- Temporizador 0
        Timer1    = memory.read_u16_le(MemoryMap.Player.Timer1, domain),    -- Temporizador 1
    }
end

--- Leitura de Posições (Referência Futura e Posição Base)
--- @param domain string|nil
function readPlayerPosition(domain)
    domain = domain or DOMAIN
    return {
        Fpos_X    = memory.read_s16_le(MemoryMap.Player.Fpos_X, domain),    -- Posição futura/referência X
        Fpos_Y    = memory.read_s16_le(MemoryMap.Player.Fpos_Y, domain),    -- Posição futura/referência Y
        Fpos_Z    = memory.read_s16_le(MemoryMap.Player.Fpos_Z, domain),    -- Posição futura/referência Z
        BasePos_X = memory.read_s16_le(MemoryMap.Player.BasePos_X, domain), -- Posição base X
        BasePos_Y = memory.read_s16_le(MemoryMap.Player.BasePos_Y, domain), -- Posição base Y
        BasePos_Z = memory.read_s16_le(MemoryMap.Player.BasePos_Z, domain), -- Posição base Z
    }
end

--- Função agregadora para ler TODOS os dados do Jogador de uma vez
--- @param domain string|nil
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
-- 2. ESTRUTURA: LOCALIZAÇÃO, SALVAMENTO, INVENTÁRIO, BAÚ, FLAGS, MENU, INIMIGOS
-- ============================================================================

--- Leitura das Informações de Localização (Estágio, Sala, Câmera atual e anterior)
--- @param domain string|nil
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

--- Leitura do Bloco de Dados Salvos (Save Data na RAM)
--- @param domain string|nil
function readSaveData(domain)
    domain = domain or DOMAIN
    return {
        PlayerLife = memory.read_s16_le(MemoryMap.SaveData.PlayerLife, domain),
        Pos_X      = memory.read_s16_le(MemoryMap.SaveData.Pos_X, domain),
        Pos_Y      = memory.read_s16_le(MemoryMap.SaveData.Pos_Y, domain),
        Pos_Z      = memory.read_s16_le(MemoryMap.SaveData.Pos_Z, domain),
    }
end

--- Leitura do Inventário do Jogador (Slots 1-10 + Isqueiro + Equipado)
--- @param domain string|nil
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

--- Leitura de todos os 63 Slots do Baú (Item Box)
--- Região: 0x0D4A68 até 0x0D4B60 (63 slots x 4 bytes)
--- @param domain string|nil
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

--- Dump bruto da região de flags/eventos do SAVE_DATA (0x0D482E a 0x0D4926).
--- NOTA TÉCNICA: Esta região engloba múltiplos campos (Scenario_flg, Common_flg,
--- Room_flg, Enemy_flg, etc.). Os valores representam o dump bruto da região
--- e ainda não estão semanticamente mapeados individualmente.
--- @param domain string|nil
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

--- Leitura de Menus, Interface e Estado das Telas
--- @param domain string|nil
function readMenuData(domain)
    domain = domain or DOMAIN
    return {
        ScreenStatus = memory.read_u16_le(MemoryMap.Screen.StatusFlg, domain),
        MainRtn      = memory.read_u8(MemoryMap.StatusUI.MainRtn, domain),
        SubRtn0      = memory.read_u8(MemoryMap.StatusUI.SubRtn0, domain),
        SubRtn1      = memory.read_u8(MemoryMap.StatusUI.SubRtn1, domain),
        SubRtn2      = memory.read_u8(MemoryMap.StatusUI.SubRtn2, domain),
        EquipItemNo  = memory.read_u8(MemoryMap.StatusUI.EquipItemNo, domain),
        IcursolMain  = memory.read_u8(MemoryMap.StatusUI.IcursolMain, domain),
        Mcursol0     = memory.read_u8(MemoryMap.StatusUI.Mcursol0, domain),
        Mcursol1     = memory.read_u8(MemoryMap.StatusUI.Mcursol1, domain),
        StType       = memory.read_u8(MemoryMap.StatusUI.StType, domain), -- 1 = Chest, 2 = Item, 3 = Map
        FSelBook     = memory.read_u8(MemoryMap.StatusUI.FSelBook, domain),
        FSelFile     = memory.read_u8(MemoryMap.StatusUI.FSelFile, domain),
        FPageNo      = memory.read_u8(MemoryMap.StatusUI.FPageNo, domain),
        ItemboxTpage = memory.read_u8(MemoryMap.StatusUI.ItemboxTpage, domain),
        FReadChar    = memory.read_u8(MemoryMap.StatusUI.FReadChar, domain),
        ExitFlg      = memory.read_u8(MemoryMap.StatusUI.ExitFlg, domain),
        FileFlg      = memory.read_u8(MemoryMap.StatusUI.FileFlg, domain),
        MapNo        = memory.read_u8(MemoryMap.StatusUI.MapNo, domain),
        IboxSel      = memory.read_u8(MemoryMap.StatusUI.IboxSel, domain),
    }
end

--- Leitura da Tabela de Ponteiros de Inimigos (G.pEnemy[0..33])
--- Ponteiros mapeados de 0x0CFE14 até 0x0CFE98 (34 entradas de 4 bytes).
---
--- NOTA SOBRE CONVERSÃO DE PONTEIROS PSX PARA MainRAM (BIZHAWK):
--- No PSX, os endereços virtuais utilizam os segmentos KSEG0 (0x80000000 - 0x801FFFFF)
--- ou KSEG1 (0xA0000000 - 0xA01FFFFF).
--- O domínio "MainRAM" no BizHawk acessa a RAM física diretamente a partir do offset 0x00000000.
--- Aplica-se a máscara `bit.band(enemyPtr, 0x00FFFFFF)` para remover o prefixo de segmento
--- e obter o offset relativo na MainRAM (ex: 0x800D1234 passa a ser 0x000D1234).
---
--- NOTA DE SEGURANÇA TÉCNICA:
--- A leitura de campos internos da struct ENEMY_WORK (como Vida, Posições X/Y/Z e Tipo ID)
--- foi removida e marcada como TODO até confirmação exata dos offsets para o SLUS-00748.
--- @param domain string|nil
function readEnemyData(domain)
    domain = domain or DOMAIN
    local enemies = {}

    for i = 0, MemoryMap.Enemies.MaxCount - 1 do
        local ptrAddress = MemoryMap.Enemies.BasePointer + (i * 4)
        local enemyPtr = memory.read_u32_le(ptrAddress, domain)

        -- Se o ponteiro for válido (diferente de 0), calcula o offset na MainRAM
        if enemyPtr ~= 0 then
            local ramOffset = bit.band(enemyPtr, 0x00FFFFFF)

            enemies[i] = {
                Pointer   = enemyPtr,
                RamOffset = ramOffset,
                -- TODO: Validar offsets internos da struct ENEMY_WORK para SLUS-00748 (ex: Life, Pos_X, Pos_Y, Pos_Z, Id)
            }
        end
    end

    return enemies
end


-- ============================================================================
-- 3. FUNÇÃO MASTER: READ GAME DATA
-- ============================================================================

--- Lê TODOS os dados do jogo de uma só vez
--- @param domain string|nil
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

-- Diz ao BizHawk qual domínio vamos usar
memory.usememorydomain(DOMAIN)

while true do

    
    -- Número do frame atual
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

    emu.frameadvance()
end