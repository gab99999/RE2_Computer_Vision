---@diagnostic disable: undefined-global


local ADDRESS = 0x0CFB74
local DOOR_MASK = 0x02000000
local DOMAIN = "MainRAM"

local previous_state = nil

print("Monitoramento de transicao de portas iniciado")

while true do

    local flags = memory.read_u32_le(ADDRESS, DOMAIN)

    local door_active = (flags & DOOR_MASK) ~= 0

    if door_active ~= previous_state then

        if door_active then
            print("PORTA: TRANSICAO INICIADA")
        else
            print("PORTA: TRANSICAO ENCERRADA")
        end

        print(string.format("System_flg: %08X", flags))

        previous_state = door_active
    end

    emu.frameadvance()
end
