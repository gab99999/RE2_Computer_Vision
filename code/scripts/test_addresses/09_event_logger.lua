-- ==========================================
-- Resident Evil 2 - Event Flag Logger
-- SLUS-00748 (Leon A / NTSC-U)
-- ==========================================
---@diagnostic disable: undefined-global

local DOMAIN = "MainRAM"
local StartAddr = 0x0D482E
local EndAddr = 0x0D4926

-- ==========================================
-- DECISÃO DE DESIGN SOBRE A LARGURA DE LEITURA
-- ==========================================
-- Os endereços desta região são lidos como palavras de 16 bits (u16_le) 
-- com incremento de 2 bytes, alinhado com o padrão observado na engine do RE2 
-- para blocos de flags e estados de eventos (conforme verificado nos testes 
-- anteriores da base de código). Ler por palavras de 2 bytes evita ruídos 
-- de desalinhamento e mapeia corretamente a estrutura de dados do jogo.
-- ==========================================

-- Geração de nome de arquivo exclusivo por sessão (timestamp) para evitar sobrescrita
local timestamp_file = os.date("%Y%m%d_%H%M%S")
local filename = string.format("event_flags_log_%s.csv", timestamp_file)

local file, err = io.open(filename, "w")
local file_error = nil

if not file then
    file_error = "Erro ao criar arquivo CSV: " .. tostring(err)
else
    -- Cabeçalho do CSV padronizado
    file:write("timestamp,frame,address,previous_value,new_value,previous_decimal,new_decimal\n")
    file:flush()
end

-- Inicialização: leitura e armazenamento dos valores iniciais
local previous_values = {}
local monitored_count = 0

for addr = StartAddr, EndAddr, 2 do
    local initial_val = memory.read_u16_le(addr, DOMAIN)
    previous_values[addr] = initial_val
    monitored_count = monitored_count + 1
end

local total_changes = 0
local last_change_info = "Nenhuma alteração registrada ainda"

-- ==========================================
-- LOOP PRINCIPAL DE MONITORAMENTO
-- ==========================================
while true do
    local current_frame = emu.framecount()
    local current_time = os.date("%H:%M:%S")

    -- Varredura contínua de toda a região especificada
    for addr = StartAddr, EndAddr, 2 do
        local current_val = memory.read_u16_le(addr, DOMAIN)
        local prev_val = previous_values[addr]

        -- Detecta mudança real entre duas leituras consecutivas
        if current_val ~= prev_val then
            total_changes = total_changes + 1
            
            local addr_str = string.format("0x%06X", addr)
            local prev_hex = string.format("0x%04X", prev_val)
            local curr_hex = string.format("0x%04X", current_val)
            
            -- Gravação imediata no CSV com flush para segurança de dados
            if file then
                file:write(string.format("%s,%d,%s,%s,%s,%d,%d\n", 
                    current_time, current_frame, addr_str, prev_hex, curr_hex, prev_val, current_val))
                file:flush()
            end

            last_change_info = string.format("[%s] %s mudou: %s -> %s", current_time, addr_str, prev_hex, curr_hex)
            
            -- Atualiza a referência para o novo valor detectado (transição única)
            previous_values[addr] = current_val
        end
    end

    -- ==========================================
    -- INTERFACE VISUAL NO BIZHAWK (HUD LEVE)
    -- ==========================================
    local x, y, step = 10, 10, 14
    gui.text(x, y, "=== RE2 EVENT FLAG LOGGER ==="); y = y + step
    gui.text(x, y, string.format("Status: ATIVO | Frame: %d", current_frame)); y = y + step
    gui.text(x, y, string.format("Endereços Monitorados: %d palavras (16-bit)", monitored_count)); y = y + step
    gui.text(x, y, string.format("Total de Mudanças Salvas: %d", total_changes)); y = y + step
    gui.text(x, y, string.format("Arquivo CSV: %s", filename)); y = y + step
    
    if file_error then
        gui.text(x, y, file_error); y = y + step
    else
        gui.text(x, y, "Última: " .. last_change_info); y = y + step
    end

    emu.frameadvance()
end