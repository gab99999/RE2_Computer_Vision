-- ==========================================
-- Teste 03: Save Data
-- SLUS-00748 (Leon Disc)
-- ==========================================
---@diagnostic disable: undefined-global

local DOMAIN = "MainRAM"

local Addrs = {
    PlayerLife    = 0x0D46BE,
    Pos_X         = 0x0D46C6,
    Pos_Y         = 0x0D46C8,
    Pos_Z         = 0x0D46CA,
}

while true do
    local x, y, step = 10, 10, 14
    gui.text(x, y, "=== TESTE 03: SAVE DATA ==="); y = y + step

    gui.text(x, y, string.format("Save PlayerLife (0x0D46BE): %d", memory.read_s16_le(Addrs.PlayerLife, DOMAIN))); y = y + step
    gui.text(x, y, string.format("Save Pos_X (0x0D46C6): %d", memory.read_s16_le(Addrs.Pos_X, DOMAIN))); y = y + step
    gui.text(x, y, string.format("Save Pos_Y (0x0D46C8): %d", memory.read_s16_le(Addrs.Pos_Y, DOMAIN))); y = y + step
    gui.text(x, y, string.format("Save Pos_Z (0x0D46CA): %d", memory.read_s16_le(Addrs.Pos_Z, DOMAIN))); y = y + step

    emu.frameadvance()
end