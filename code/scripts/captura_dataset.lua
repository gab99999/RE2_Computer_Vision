
-- RE2 Dual Shock - Captura sincronizada de imagens e metadados
-- Captura a cada 60 frames, ignorando portas, cinematics e transições.

---@diagnostic disable: undefined-global

--------------------------------------------------
-- CONFIGURAÇÕES
--------------------------------------------------

local BASE_PATH = "C:\\Users\\mathe\\OneDrive\\Documentos\\GitHub\\RE2_Computer_Vision\\code\\dataset\\"
local IMAGE_PATH = BASE_PATH .. "images\\"
local CSV_PATH = BASE_PATH .. "metadata.csv"

local CAPTURE_INTERVAL = 60

--------------------------------------------------
-- ENDEREÇOS DE MEMÓRIA
--------------------------------------------------

local ADDR = {
    Stage = 0x0D481C,
    Room = 0x0D481E,
    CutNo = 0x0D4820,
    MainRtn = 0x0D5BF0,

    SystemFlags = 0x0CFB74,
    StatusFlags = 0x0CFBD8
}

local DOMAIN = "MainRAM"

--------------------------------------------------
-- FLAGS QUE BLOQUEIAM A CAPTURA
--------------------------------------------------

-- G.System_flg
local SYSTEM_FILTERS = {
    {
        mask = 0x02000000,
        reason = "Transicao de porta"
    },
    {
        mask = 0x00004000,
        reason = "Inicializacao de porta"
    },
    {
        mask = 0x00000200,
        reason = "Video STR"
    },
    {
        mask = 0x00008000,
        reason = "Video XA"
    },
    {
        mask = 0x00002000,
        reason = "Modo demonstracao"
    },
    {
        mask = 0x00010000,
        reason = "Fade out"
    },
    {
        mask = 0x00200000,
        reason = "Sequencia de encerramento"
    },
    {
        mask = 0x04000000,
        reason = "Game over"
    }
}

-- G.Status_flg
local STATUS_FILTERS = {
    {
        mask = 0x00000010,
        reason = "Cinematica (letterbox)"
    },
    {
        mask = 0x00020000,
        reason = "Carregamento de porta"
    },
    {
        mask = 0x00080000,
        reason = "Fade de sala"
    },
    {
        mask = 0x00400000,
        reason = "Limpeza de fundo da porta"
    },
    {
        -- Flag sem nome confirmado.
        -- Setada durante mudancas de fundo/corte de camera.
        mask = 0x00100000,
        reason = "Mudanca de fundo ou camera"
    }
}

--------------------------------------------------
-- ARQUIVO CSV
--------------------------------------------------

-- Verifica se o CSV ja existe.
local existing = io.open(CSV_PATH, "r")
local csv_exists = existing ~= nil

if existing then
    existing:close()
end

-- Abre em modo append para preservar capturas anteriores.
local csv = assert(
    io.open(CSV_PATH, "a"),
    "Nao foi possivel abrir o metadata.csv"
)

-- Cabecalho apenas na primeira execucao.
if not csv_exists then
    csv:write("frame,image,stage,room,cut_no,main_rtn\n")
    csv:flush()
end

--------------------------------------------------
-- FUNÇÕES
--------------------------------------------------

local function check_filters(flags, filters)
    for _, filter in ipairs(filters) do
        if (flags & filter.mask) ~= 0 then
            return filter.reason
        end
    end

    return nil
end

-- Verifica se o jogo esta em uma situacao
-- na qual nao devemos salvar screenshots.
local function get_block_reason()

    local system_flags = memory.read_u32_le(
        ADDR.SystemFlags,
        DOMAIN
    )

    local status_flags = memory.read_u32_le(
        ADDR.StatusFlags,
        DOMAIN
    )

    local reason = check_filters(
        system_flags,
        SYSTEM_FILTERS
    )

    if reason then
        return reason
    end

    reason = check_filters(
        status_flags,
        STATUS_FILTERS
    )

    if reason then
        return reason
    end

    return nil
end

--------------------------------------------------
-- LEITURA DOS METADADOS
--------------------------------------------------

local function read_metadata()

    return {
        stage = memory.read_u16_le(ADDR.Stage, DOMAIN),
        room = memory.read_u16_le(ADDR.Room, DOMAIN),
        cut_no = memory.read_u16_le(ADDR.CutNo, DOMAIN),
        main_rtn = memory.read_u8(ADDR.MainRtn, DOMAIN)
    }

end

--------------------------------------------------
-- CAPTURA
--------------------------------------------------

local function capture(frame)

    local metadata = read_metadata()

    local filename = string.format(
        "frame_%08d.png",
        frame
    )

    local image_file = IMAGE_PATH .. filename

    -- Captura a imagem do frame atual.
    local success, err = pcall(
        client.screenshot,
        image_file
    )

    if not success then
        print("ERRO ao capturar imagem: " .. tostring(err))
        return
    end

    -- Registra os metadados associados a imagem.
    csv:write(string.format(
        "%d,%s,%d,%d,%d,%d\n",
        frame,
        filename,
        metadata.stage,
        metadata.room,
        metadata.cut_no,
        metadata.main_rtn
    ))

    csv:flush()

    print(string.format(
        "Captura: %d | Stage: %d | Room: %d | Cut: %d | MainRtn: %d",
        frame,
        metadata.stage,
        metadata.room,
        metadata.cut_no,
        metadata.main_rtn
    ))

end

--------------------------------------------------
-- EXECUÇÃO
--------------------------------------------------

print("--------------------------------------")
print("RE2 - CAPTURA DE DATASET INICIADA")
print("Intervalo: " .. CAPTURE_INTERVAL .. " frames")
print("Destino: " .. BASE_PATH)
print("Filtro de cinematics: ATIVO")
print("--------------------------------------")

local last_block_reason = nil

while true do

    local frame = emu.framecount()

    -- Verifica as flags em todos os frames.
    local block_reason = get_block_reason()

    -- Informa quando a captura e bloqueada ou retomada.
    if block_reason ~= last_block_reason then

        if block_reason then
            print("[CAPTURA SUSPENSA] " .. block_reason)

        elseif last_block_reason ~= nil then
            print("[CAPTURA RETOMADA] Gameplay liberado")
        end

        last_block_reason = block_reason
    end

    -- Captura somente quando nao houver bloqueio.
    if frame % CAPTURE_INTERVAL == 0 and not block_reason then
        capture(frame)
    end

    emu.frameadvance()

end
