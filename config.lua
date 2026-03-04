--[[--+-+-+-+-+-+-+-+-+-+-+-+-+-+--
 Desenvolvido por @victorgs062
 
 Para abrir o rádio utilizando inventário, utilize:
 exports["S_RadioComunicador"]:openRadio(player) -- Server-Side
--]]--+-+-+-+-+-+-+-+-+-+-+-+-+-+--

config = {
	['open command'] = true, -- Permite abrir via comando
	['open bind'] = true, -- Permite abrir via tecla
	['open inventory'] = true, -- Exige item no inventário

	['bind'] = "F9", -- Tecla para abrir o rádio
	['command'] = "radio", -- Comando para abrir o rádio
};    

notify = {
    ['success'] = "success",
    ['warning'] = "warning",
    ['error'] = "error",
    ['info'] = "info"
};

geral = {
	['getItem'] = function(element)
        return exports["inventario"]:hasItemInv(element, 21);
    end,
	['sNotify'] = function(element, message, type)
        return exports["infobox"]:addNotification(element, message, notify[type]);
    end,
    ['cNotify'] = function(element, message, type)
        return exports["infobox"]:addNotification(message, notify[type]);
    end
};