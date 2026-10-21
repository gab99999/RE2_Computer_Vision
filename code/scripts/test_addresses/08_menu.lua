-- ==========================================
-- Teste 08: Menu e Estados de Jogo
-- SLUS-00748 (Leon Disc)
-- ==========================================
---@diagnostic disable: undefined-global

local DOMAIN = "MainRAM"

local Addrs = {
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
}

while true do
    local x, y, step = 10, 10, 12
    gui.text(x, y, "=== TESTE 08: MENU & ESTADOS ==="); y = y + step

    gui.text(x, y, string.format("MainRtn: %d | SubRtn: %d, %d, %d", memory.read_u8(Addrs.MainRtn, DOMAIN), memory.read_u8(Addrs.SubRtn0, DOMAIN), memory.read_u8(Addrs.SubRtn1, DOMAIN), memory.read_u8(Addrs.SubRtn2, DOMAIN))); y = y + step
    gui.text(x, y, string.format("EquipItemNo: %d | MapNo: %d", memory.read_u8(Addrs.EquipItemNo, DOMAIN), memory.read_u8(Addrs.MapNo, DOMAIN))); y = y + step
    gui.text(x, y, string.format("IcursolMain: %d | IboxSel: %d", memory.read_u8(Addrs.IcursolMain, DOMAIN), memory.read_u8(Addrs.IboxSel, DOMAIN))); y = y + step
    gui.text(x, y, string.format("Mcursol0: %d | Mcursol1: %d", memory.read_u8(Addrs.Mcursol0, DOMAIN), memory.read_u8(Addrs.Mcursol1, DOMAIN))); y = y + step
    gui.text(x, y, string.format("FSelBook: %d | FSelFile: %d | FPageNo: %d", memory.read_u8(Addrs.FSelBook, DOMAIN), memory.read_u8(Addrs.FSelFile, DOMAIN), memory.read_u8(Addrs.FPageNo, DOMAIN))); y = y + step
    gui.text(x, y, string.format("ItemboxTpage: %d | QuickHelper: %d", memory.read_u8(Addrs.ItemboxTpage, DOMAIN), memory.read_u8(Addrs.QuickHelper, DOMAIN))); y = y + step
    gui.text(x, y, string.format("ExitFlg: %d | FileFlg: %d", memory.read_u8(Addrs.ExitFlg, DOMAIN), memory.read_u8(Addrs.FileFlg, DOMAIN))); y = y + step

    emu.frameadvance()
end