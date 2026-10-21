-- ==========================================
-- Teste 07: Inimigos (Array de Ponteiros)
-- SLUS-00748 (Leon Disc)
-- ==========================================
---@diagnostic disable: undefined-global

local DOMAIN = "MainRAM"
local BasePointer = 0x0CFE14
local MaxCount = 34

while true do
    local x, y, step = 10, 10, 11
    gui.text(x, y, "=== TESTE 07: INIMIGOS (Ponteiros) ==="); y = y + step

    local activeCount = 0
    for i = 0, MaxCount - 1 do
        local ptrAddr = BasePointer + (i * 4)
        local enemyPtr = memory.read_u32_le(ptrAddr, DOMAIN)

        if enemyPtr ~= 0 then
            activeCount = activeCount + 1
            if activeCount <= 15 then
                local ramOffset = bit.band(enemyPtr, 0x00FFFFFF)
                gui.text(x, y, string.format("[%02d] Ptr: 0x%08X -> Offset: 0x%06X", i, enemyPtr, ramOffset))
                y = y + step
            end
        end
    end

    gui.text(x, y, string.format("Total Ativos Encontrados: %d / %d", activeCount, MaxCount))
    emu.frameadvance()
end