-- WeedMod_Logger.lua
-- Registro de errores de Weed Mod cxnfu (autor: cxnfu).
-- Cada error capturado se guarda en DOS lugares:
--   1) La consola del juego, con la etiqueta [WeedMod_cxnfu] (queda en console.txt).
--   2) El archivo weedmod_cxnfu_errors.log en la carpeta Zomboid del usuario,
--      listo para enviarlo y que se pueda revisar y corregir el error.

WeedModLog = WeedModLog or {}

local LOG_FILE = "weedmod_cxnfu_errors.log"
local TAG = "[WeedMod_cxnfu]"

local function stamp()
    local ms = "?"
    pcall(function() ms = tostring(getTimeInMillis()) end)
    local fecha = ""
    pcall(function()
        local gt = getGameTime()
        fecha = string.format(" | juego: %02d/%02d/%d %02d:%02d",
            gt:getDay(), gt:getMonth() + 1, gt:getYear(), gt:getHour(), gt:getMinutes())
    end)
    return "ms=" .. ms .. fecha
end

local function writeLine(line)
    print(line)
    local ok, writer = pcall(function() return getModStorage():writer(LOG_FILE) end)
    if ok and writer then
        pcall(function()
            writer:write(line .. "\r\n")
            writer:close()
        end)
    end
end

function WeedModLog.info(msg)
    writeLine(TAG .. "[INFO] " .. stamp() .. " | " .. tostring(msg))
end

function WeedModLog.warn(context, msg)
    writeLine(TAG .. "[WARN] " .. stamp() .. " | " .. tostring(context) .. " | " .. tostring(msg))
end

function WeedModLog.error(context, err)
    local detalle = tostring(err)
    if debug and debug.traceback then
        detalle = detalle .. "\n" .. debug.traceback("", 2)
    end
    writeLine(TAG .. "[ERROR] " .. stamp() .. " | " .. tostring(context) .. " | " .. detalle)
end

-- Envuelve una funcion para que cualquier error quede registrado
-- en el log en vez de perderse. Uso: WeedModLog.safe("Nombre", fn)
function WeedModLog.safe(context, fn)
    return function(...)
        local ok, result = pcall(fn, ...)
        if not ok then
            WeedModLog.error(context, result)
        end
        return result
    end
end

Events.OnGameBoot.Add(function()
    WeedModLog.info("Sesion iniciada - Weed Mod cxnfu v1.0.0 - registro de errores activo")
end)
