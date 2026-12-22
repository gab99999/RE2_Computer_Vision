
-- RE2 Dual Shock - Dataset multitarefa
-- Captura gameplay, menus e transicoes.
-- Cinematicas continuam sendo ignoradas.

---@diagnostic disable: undefined-global

--------------------------------------------------
-- CONFIGURACOES
--------------------------------------------------

local BASE_PATH = "C:\\Users\\mathe\\OneDrive\\Documentos\\GitHub\\RE2_Computer_Vision\\code\\dataset\\"

local IMAGE_PATH = BASE_PATH .. "images\\"
local CSV_PATH = BASE_PATH .. "metadata_multitask.csv"

local NORMAL_INTERVAL = 15
local TRANSITION_INTERVAL = 10

-- Identificador desta execucao.
local RUN_ID = os.date("%Y%m%d_%H%M%S")

--------------------------------------------------
-- ENDERECOS DE MEMORIA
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
-- FLAGS DE CINEMATICA
--------------------------------------------------

-- Essas flags impedem a captura.
-- Transicoes de porta NAO estao nesta lista.

local CINEMATIC_SYSTEM_FILTERS = {
    {
        mask = 0x00000200,
        reason = "Video STR"
    },

    {
        mask = 0x00002000,
        reason = "Modo demonstracao"
    },
    {
        mask = 0x00200000,
        reason = "Sequencia de encerramento"
    }
}

local CINEMATIC_STATUS_FILTERS = {
    {
        mask = 0x00000010,
        reason = "Cinematica (letterbox)"
    }
}

--------------------------------------------------
-- FLAGS DE TRANSICAO
--------------------------------------------------

-- Flags relacionadas ao processo de passagem por portas.
-- A flag 0x00100000 nao foi incluida porque seu
-- significado ainda nao esta confirmado.

local TRANSITION_SYSTEM_MASK =
    0x02000000 | -- SYS_DOOR_PROCESS
    0x00004000   -- SYS_DOOR_INIT

local TRANSITION_STATUS_MASK =
    0x00020000 | -- STAT_DOOR_LOAD
    0x00080000 | -- STAT_ROOM_FADE
    0x00400000   -- STAT_DOOR_BG_CLEAR

--------------------------------------------------
-- ARQUIVO CSV
--------------------------------------------------

local existing = io.open(CSV_PATH, "r")
local csv_exists = existing ~= nil

if existing then
    existing:close()
end

local csv = assert(
    io.open(CSV_PATH, "a"),
    "Nao foi possivel abrir metadata_multitask.csv"
)

if not csv_exists then
    csv:write(
        "frame,image,run_id,stage,room,cut_no,main_rtn," ..
        "screen_type,stage_valid,room_valid,cut_valid," ..
        "system_flags,status_flags\n"
    )

    csv:flush()
end

--------------------------------------------------
-- FUNCOES AUXILIARES
--------------------------------------------------

local function check_filters(flags, filters)

    for _, filter in ipairs(filters) do

        if (flags & filter.mask) ~= 0 then
            return filter.reason
        end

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
        main_rtn = memory.read_u8(ADDR.MainRtn, DOMAIN),

        system_flags = memory.read_u32_le(
            ADDR.SystemFlags,
            DOMAIN
        ),

        status_flags = memory.read_u32_le(
            ADDR.StatusFlags,
            DOMAIN
        )
    }

end

--------------------------------------------------
-- IDENTIFICACAO DO ESTADO DA TELA
--------------------------------------------------

local function get_screen_type(metadata)

    local system_flags = metadata.system_flags
    local status_flags = metadata.status_flags

    -- Primeiro: verifica se e uma cinematica.
    local reason = check_filters(
        system_flags,
        CINEMATIC_SYSTEM_FILTERS
    )

    if reason then
        return "cinematic", reason
    end

    reason = check_filters(
        status_flags,
        CINEMATIC_STATUS_FILTERS
    )

    if reason then
        return "cinematic", reason
    end

    -- Segundo: verifica se esta em transicao de porta.
    local system_transition =
        (system_flags & TRANSITION_SYSTEM_MASK) ~= 0

    local status_transition =
        (status_flags & TRANSITION_STATUS_MASK) ~= 0

    if system_transition or status_transition then
        return "transition", nil
    end

    -- Terceiro: identifica gameplay e menu.
    -- Valores observados nos testes iniciais:
    -- MainRtn 1 = estados de menu
    -- MainRtn 2 = gameplay

    if metadata.main_rtn == 1 then
        return "menu", nil

    elseif metadata.main_rtn == 2 then
        return "gameplay", nil
    end

    return "other", nil

end

--------------------------------------------------
-- CAPTURA
--------------------------------------------------

local function capture(frame, metadata, screen_type)

    local filename = string.format(
        "run_%s_frame_%08d.png",
        RUN_ID,
        frame
    )

    local image_file = IMAGE_PATH .. filename

    local success, err = pcall(
        client.screenshot,
        image_file
    )

    if not success then
        print("ERRO ao capturar imagem: " .. tostring(err))
        return
    end

    -- Stage, room e cut so considerados labels
    -- validas quando a imagem representa gameplay.

    local stage_valid = 0
    local room_valid = 0
    local cut_valid = 0

    if screen_type == "gameplay" then
        stage_valid = 1
        room_valid = 1
        cut_valid = 1
    end

    csv:write(string.format(
        "%d,%s,%s,%d,%d,%d,%d,%s,%d,%d,%d,%u,%u\n",

        frame,
        filename,
        RUN_ID,

        metadata.stage,
        metadata.room,
        metadata.cut_no,
        metadata.main_rtn,

        screen_type,

        stage_valid,
        room_valid,
        cut_valid,

        metadata.system_flags,
        metadata.status_flags
    ))

    csv:flush()

    print(string.format(
        "Captura: %d | Tipo: %s | Stage: %d | Room: %d | Cut: %d | MainRtn: %d",
        frame,
        screen_type,
        metadata.stage,
        metadata.room,
        metadata.cut_no,
        metadata.main_rtn
    ))

end

--------------------------------------------------
-- EXECUCAO
--------------------------------------------------

print("--------------------------------------")
print("RE2 - DATASET MULTITAREFA")
print("Run ID: " .. RUN_ID)
print("Captura normal: " .. NORMAL_INTERVAL .. " frames")
print("Captura transicao: " .. TRANSITION_INTERVAL .. " frames")
print("Destino: " .. BASE_PATH)
print("--------------------------------------")

local last_screen_type = nil
local last_cinematic_reason = nil

while true do

    local frame = emu.framecount()

    local metadata = read_metadata()

    if frame % 60 == 0 then
        print(string.format(
            "[DEBUG] MainRtn: %d | SystemFlags: 0x%08X | StatusFlags: 0x%08X",
            metadata.main_rtn,
            metadata.system_flags,
            metadata.status_flags
        ))
    end

    local screen_type, cinematic_reason =
        get_screen_type(metadata)

    -- Informa mudancas no estado da tela.
    if screen_type ~= last_screen_type then

        print(
            "[ESTADO] " ..
            tostring(last_screen_type) ..
            " -> " ..
            screen_type
        )

        last_screen_type = screen_type
    end

    -- Informa quando uma cinematica e ignorada.
    if cinematic_reason ~= last_cinematic_reason then

        if cinematic_reason then
            print("[CAPTURA SUSPENSA] " .. cinematic_reason)
        elseif last_cinematic_reason then
            print("[CAPTURA RETOMADA]")
        end

        last_cinematic_reason = cinematic_reason
    end

    -- Cinematicas nao sao capturadas.
    if screen_type ~= "cinematic" then

        local interval = NORMAL_INTERVAL

        if screen_type == "transition" then
            interval = TRANSITION_INTERVAL
        end

        if frame % interval == 0 then
            capture(frame, metadata, screen_type)
        end

    end

    emu.frameadvance()

end
