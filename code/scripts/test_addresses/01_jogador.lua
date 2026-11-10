-- ==========================================
-- Teste 01: Jogador (Player Data)
-- SLUS-00748 (Leon Disc)
-- ==========================================
---@diagnostic disable: undefined-global

local DOMAIN = "MainRAM"

local Addrs = {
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
}

while true do
    local x, y, step = 10, 10, 12
    gui.text(x, y, "=== TESTE 01: JOGADOR ==="); y = y + step

    gui.text(x, y, string.format("Life: %d / MaxLife: %d", memory.read_s16_le(Addrs.Life, DOMAIN), memory.read_s16_le(Addrs.MaxLife, DOMAIN))); y = y + step
    gui.text(x, y, string.format("Pos X: %d | Y: %d | Z: %d", memory.read_s16_le(Addrs.Fpos_X, DOMAIN), memory.read_s16_le(Addrs.Fpos_Y, DOMAIN), memory.read_s16_le(Addrs.Fpos_Z, DOMAIN))); y = y + step
    gui.text(x, y, string.format("BasePos X: %d | Y: %d | Z: %d", memory.read_s16_le(Addrs.BasePos_X, DOMAIN), memory.read_s16_le(Addrs.BasePos_Y, DOMAIN), memory.read_s16_le(Addrs.BasePos_Z, DOMAIN))); y = y + step
    gui.text(x, y, string.format("MoveNo: %d | MoveCnt: %d", memory.read_u8(Addrs.MoveNo, DOMAIN), memory.read_u8(Addrs.MoveCnt, DOMAIN))); y = y + step
    gui.text(x, y, string.format("StatusFlg: 0x%04X | InScreen: %d", memory.read_u16_le(Addrs.StatusFlg, DOMAIN), memory.read_u8(Addrs.InScreen, DOMAIN))); y = y + step
    gui.text(x, y, string.format("DamageFlg: 0x%04X | No: %d | Cnt: %d", memory.read_u16_le(Addrs.DamageFlg, DOMAIN), memory.read_u8(Addrs.DamageNo, DOMAIN), memory.read_u8(Addrs.DamageCnt, DOMAIN))); y = y + step
    gui.text(x, y, string.format("Timer0: %d | Timer1: %d", memory.read_u16_le(Addrs.Timer0, DOMAIN), memory.read_u16_le(Addrs.Timer1, DOMAIN))); y = y + step
    gui.text(x, y, string.format("DLife C: %d | D: %d | U: %d", memory.read_s16_le(Addrs.DLifeC, DOMAIN), memory.read_s16_le(Addrs.DLifeD, DOMAIN), memory.read_s16_le(Addrs.DLifeU, DOMAIN))); y = y + step

    emu.frameadvance()
end