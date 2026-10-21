-- ==========================================
-- Teste 05: Baú (Item Box)
-- SLUS-00748 (Leon Disc)
-- ==========================================
---@diagnostic disable: undefined-global

local DOMAIN = "MainRAM"
local BaseSlot = 0x0D4A68
local maxSlots = 63
local scrollOffset = 0

while true do
    local keys = input.get()
    if keys["Down"] and scrollOffset < (maxSlots - 15) then scrollOffset = scrollOffset + 1 end
    if keys["Up"] and scrollOffset > 0 then scrollOffset = scrollOffset - 1 end

    local x, y, step = 10, 10, 11
    gui.text(x, y, "=== TESTE 05: BAÚ (63 Slots) ==="); y = y + step
    gui.text(x, y, "Use Setas Cima/Baixo para rolar a lista"); y = y + step
    y = y + 2

    for i = 1, 15 do
        local idx = scrollOffset + i
        if idx <= maxSlots then
            local slotAddr = BaseSlot + ((idx - 1) * 4)
            local id = memory.read_u8(slotAddr, DOMAIN)
            local qty = memory.read_u8(slotAddr + 1, DOMAIN)
            gui.text(x, y, string.format("Chest[%02d] (0x%06X) -> ID: %3d | Qty: %3d", idx, slotAddr, id, qty))
            y = y + step
        end
    end

    emu.frameadvance()
end