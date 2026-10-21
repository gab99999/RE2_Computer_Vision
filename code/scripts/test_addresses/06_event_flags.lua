-- ==========================================
-- Teste 06: Event Flags
-- SLUS-00748 (Leon Disc)
-- ==========================================
---@diagnostic disable: undefined-global

local DOMAIN = "MainRAM"
local StartAddr = 0x0D482E
local EndAddr = 0x0D4926
local pageSize = 12
local pageIndex = 0

while true do
    local keys = input.get()
    local totalBytes = (EndAddr - StartAddr) / 2
    local maxPages = math.floor(totalBytes / pageSize)

    if keys["Right"] and pageIndex < maxPages then pageIndex = pageIndex + 1 end
    if keys["Left"] and pageIndex > 0 then pageIndex = pageIndex - 1 end

    local x, y, step = 10, 10, 11
    gui.text(x, y, string.format("=== TESTE 06: EVENT FLAGS (Pag %d/%d) ===", pageIndex + 1, maxPages + 1)); y = y + step
    gui.text(x, y, "Use Setas Esq/Dir para trocar de página"); y = y + step
    y = y + 2

    local currentAddr = StartAddr + (pageIndex * pageSize * 2)
    for i = 1, pageSize do
        if currentAddr <= EndAddr then
            local val = memory.read_u16_le(currentAddr, DOMAIN)
            gui.text(x, y, string.format("0x%06X: 0x%04X", currentAddr, val))
            y = y + step
            currentAddr = currentAddr + 2
        end
    end

    emu.frameadvance()
end