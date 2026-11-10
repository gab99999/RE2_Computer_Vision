
-- RE2 Dual Shock - Captura sincronizada de imagens e metadados
-- Versão inicial: 1 screenshot a cada 60 frames.

--------------------------------------------------
-- CONFIGURAÇÕES
--------------------------------------------------

---@diagnostic disable: undefined-global

local BASE_PATH = "C:\\Users\\mathe\\OneDrive\\Documentos\\GitHub\\RE2_Computer_Vision\\dataset\\"
local IMAGE_PATH = BASE_PATH .. "images\\"
local CSV_PATH = BASE_PATH .. "metadata.csv"

local CAPTURE_INTERVAL = 60

--------------------------------------------------
-- ENDEREÇOS DE MEMÓRIA
--------------------------------------------------

local ADDR = {
    Stage   = 0x0D481C,
    Room    = 0x0D481E,
    CutNo   = 0x0D4820,
    MainRtn = 0x0D5BF0
}

local DOMAIN = "MainRAM"

--------------------------------------------------
-- ARQUIVO CSV
--------------------------------------------------

-- Verifica se o CSV já existe.
local existing = io.open(CSV_PATH, "r")
local csv_exists = existing ~= nil

if existing then
    existing:close()
end

-- Abre em modo append para preservar capturas anteriores.
local csv = assert(io.open(CSV_PATH, "a"))

-- Cabeçalho apenas na primeira execução.
if not csv_exists then
    csv:write("frame,image,stage,room,cut_no,main_rtn\n")
    csv:flush()
end

--------------------------------------------------
-- FUNÇÕES
--------------------------------------------------

local function read_metadata()
    return {
        stage = memory.read_u16_le(ADDR.Stage, DOMAIN),
        room = memory.read_u16_le(ADDR.Room, DOMAIN),
        cut_no = memory.read_u16_le(ADDR.CutNo, DOMAIN),
        main_rtn = memory.read_u8(ADDR.MainRtn, DOMAIN)
    }
end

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

    -- Registra os metadados associados à imagem.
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
print("--------------------------------------")

while true do

    local frame = emu.framecount()

    if frame % CAPTURE_INTERVAL == 0 then
        capture(frame)
    end

    emu.frameadvance()
end
