-- ==========================================
-- Resident Evil 2 - Telemetria básica
-- SLUS-00592 (Claire Disc)
-- ==========================================

-- Domínio da RAM do PS1 no BizHawk
local DOMAIN = "MainRAM"

-- Endereço da HP:

local HP_ADDRESS = 0x0CFD06

-- Diz ao BizHawk qual domínio vamos usar
memory.usememorydomain(DOMAIN)

while true do

    -- Lê 2 bytes como inteiro com sinal, little-endian
    local hp = memory.read_s16_le(HP_ADDRESS, DOMAIN)

    -- Número do frame atual
    local frame = emu.framecount()

    -- Mostra na tela
    gui.text(10, 10, "RE2 TELEMETRY")
    gui.text(10, 25, "Frame: " .. frame)
    gui.text(10, 40, "HP: " .. hp)

    -- Espera o próximo frame
    emu.frameadvance()
end