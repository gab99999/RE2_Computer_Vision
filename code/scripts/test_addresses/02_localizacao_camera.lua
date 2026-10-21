-- ==========================================
-- Teste 02: Localização e Câmera
-- SLUS-00748 (Leon Disc)
-- ==========================================
---@diagnostic disable: undefined-global

local DOMAIN = "MainRAM"

local Addrs = {
    Stage         = 0x0D481C,
    Room          = 0x0D481E,
    CutNo         = 0x0D4820,
    RoomNoOld     = 0x0D4822,
    CutNoOld      = 0x0D4824,
    CameraScenery = 0x0CFBAA,
}

while true do
    local x, y, step = 10, 10, 14
    gui.text(x, y, "=== TESTE 02: LOCALIZAÇÃO E CÂMERA ==="); y = y + step

    gui.text(x, y, string.format("Stage (0x0D481C): %d", memory.read_u16_le(Addrs.Stage, DOMAIN))); y = y + step
    gui.text(x, y, string.format("Room  (0x0D481E): %d", memory.read_u16_le(Addrs.Room, DOMAIN))); y = y + step
    gui.text(x, y, string.format("CutNo (0x0D4820): %d", memory.read_u16_le(Addrs.CutNo, DOMAIN))); y = y + step
    gui.text(x, y, string.format("RoomOld (0x0D4822): %d", memory.read_u16_le(Addrs.RoomNoOld, DOMAIN))); y = y + step
    gui.text(x, y, string.format("CutOld  (0x0D4824): %d", memory.read_u16_le(Addrs.CutNoOld, DOMAIN))); y = y + step
    gui.text(x, y, string.format("CameraScenery (0x0CFBAA): %d", memory.read_u16_le(Addrs.CameraScenery, DOMAIN))); y = y + step

    emu.frameadvance()
end