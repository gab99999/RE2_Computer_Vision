-- ==========================================
-- Teste 04: Inventário
-- SLUS-00748 (Leon Disc)
-- ==========================================
---@diagnostic disable: undefined-global

local DOMAIN = "MainRAM"

local Addrs = {
    BaseSlot      = 0x0D4A3C,
    LighterSlot   = 0x0D4A64,
    LighterQty    = 0x0D4A65,
    BackpackState = 0x0D48C0,
}

while true do
    local x, y, step = 10, 10, 11
    gui.text(x, y, "=== TESTE 04: INVENTÁRIO (10 Slots) ==="); y = y + step
    gui.text(x, y, string.format("BackpackState (0x0D48C0): 0x%04X", memory.read_u16_le(Addrs.BackpackState, DOMAIN))); y = y + step
    gui.text(x, y, string.format("Lighter -> ID: %d | Qty: %d", memory.read_u8(Addrs.LighterSlot, DOMAIN), memory.read_u8(Addrs.LighterQty, DOMAIN))); y = y + step
    y = y + 2

    for i = 1, 10 do
        local slotAddr = Addrs.BaseSlot + ((i - 1) * 4)
        local id = memory.read_u8(slotAddr, DOMAIN)
        local qty = memory.read_u8(slotAddr + 1, DOMAIN)
        gui.text(x, y, string.format("Slot %02d (0x%06X) -> ID: %3d | Qty: %3d", i, slotAddr, id, qty))
        y = y + step
    end

    emu.frameadvance()
end