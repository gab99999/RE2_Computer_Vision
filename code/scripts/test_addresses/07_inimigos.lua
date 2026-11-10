
-- ==========================================
-- Teste 07: Inimigos (Array de Ponteiros)
-- RE2 PS1 NTSC-U - Leon A
-- ==========================================

---@diagnostic disable: undefined-global

local DOMAIN = "MainRAM"
local BASE_POINTER = 0x0CFE14
local MAX_COUNT = 34

local DISPLAY_INTERVAL = 10
local MAX_DISPLAY = 15
local LOG_FILE = "enemy_pointer_changes.csv"

-- Estado da coleta
local previousPointers = {}
local initialized = false
local frame = 0

-- Estado da interface
local displayedLines = {}
local displayedCount = 0
local displayedFrame = 0

-- Histórico
local logFile = nil
local logError = nil

-- Abre o CSV em modo append, preservando o histórico anterior.
local ok, result = pcall(function()
    local file = io.open(LOG_FILE, "a")

    if not file then
        error("Nao foi possivel abrir " .. LOG_FILE)
    end

    local size = file:seek("end")

    if size == 0 then
        file:write(
            "frame,slot,address,previous_hex,new_hex," ..
            "previous_decimal,new_decimal\n"
        )
        file:flush()
    end

    return file
end)

if ok then
    logFile = result
else
    logError = tostring(result)
end

local function logChange(frameNumber, slot, oldValue, newValue)
    if not logFile then
        return
    end

    local address = BASE_POINTER + (slot * 4)

    local line = string.format(
        "%d,%d,0x%06X,0x%08X,0x%08X,%u,%u\n",
        frameNumber,
        slot,
        address,
        oldValue,
        newValue,
        oldValue,
        newValue
    )

    local success, err = pcall(function()
        logFile:write(line)
    end)

    if not success then
        logError = tostring(err)
        pcall(function() logFile:close() end)
        logFile = nil
    end
end

while true do
    frame = frame + 1

    local currentPointers = {}
    local activeCount = 0

    -- 1. Coleta: executada em todos os frames.
    for i = 0, MAX_COUNT - 1 do
        local address = BASE_POINTER + (i * 4)
        local pointer = memory.read_u32_le(address, DOMAIN)

        currentPointers[i] = pointer

        if pointer ~= 0 then
            activeCount = activeCount + 1
        end

        -- Compara com a leitura anterior.
        if initialized then
            local oldValue = previousPointers[i]

            if pointer ~= oldValue then
                logChange(frame, i, oldValue, pointer)
            end
        end
    end

    previousPointers = currentPointers
    initialized = true

    -- 2. Atualiza o conteúdo visual a cada 10 frames.
    if frame == 1 or frame % DISPLAY_INTERVAL == 0 then
        displayedLines = {}
        displayedCount = activeCount
        displayedFrame = frame

        for i = 0, MAX_COUNT - 1 do
            local pointer = currentPointers[i]

            if pointer ~= 0 and #displayedLines < MAX_DISPLAY then
                displayedLines[#displayedLines + 1] = string.format(
                    "[%02d] Ptr: 0x%08X | Offset: 0x%06X",
                    i,
                    pointer,
                    pointer & 0x00FFFFFF
                )
            end
        end
    end

    -- 3. Desenha a interface em TODOS os frames.
    -- O conteúdo permanece estável entre atualizações.
    local x = 10
    local y = 10
    local step = 12

    gui.text(x, y, "=== TESTE 07: PONTEIROS ===")
    y = y + step

    gui.text(
        x,
        y,
        string.format(
            "Ativos: %d/%d | Snapshot: frame %d",
            displayedCount,
            MAX_COUNT,
            displayedFrame
        )
    )
    y = y + step

    for _, line in ipairs(displayedLines) do
        gui.text(x, y, line)
        y = y + step
    end

    if logError then
        gui.text(x, y, "ERRO CSV: " .. logError)
    elseif logFile then
        gui.text(x, y, "Historico CSV: ativo")
    else
        gui.text(x, y, "Historico CSV: indisponivel")
    end

    -- Evita deixar alterações apenas no buffer por muito tempo.
    if logFile and frame % 60 == 0 then
        local success, err = pcall(function()
            logFile:flush()
        end)

        if not success then
            logError = tostring(err)
            pcall(function() logFile:close() end)
            logFile = nil
        end
    end

    emu.frameadvance()
end
