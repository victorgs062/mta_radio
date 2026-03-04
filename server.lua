-- Abrir painel do rádio
-- Verifica se o jogador possui item ( caso habilitado )
function openRadio(source)
	if config['open inventory'] == true then
		local Radio = geral.getItem(source)
		if Radio and tonumber(Radio) > 0 then
		triggerClientEvent(source, 'S_PainelRadio', source)
		else
		geral.sNotify(source, "Primeiro compre um radio comunicador!", "error")
		end
	else
	triggerClientEvent(source, 'S_PainelRadio', source)
	end
end
addEvent('S_OpenRadio', true)
addEventHandler('S_OpenRadio', root, openRadio)

-- Alterar frequência do rádio
-- Recebe o valor do client e salva como elementData
function S_Frequencia(value)
	local value = tonumber(value)
	if (value) then
		if (getElementData(source, 'radinho') == true) or (not getElementData(source, 'radinho')) then
			setElementData(source, 'frequencia', value)
			geral.sNotify(source, "Frequencia alterada para "..value, "info")
		else
			geral.sNotify(source, "Radio comunicador nao equipado!", "error")
		end
	else
		geral.sNotify(source, "Insira uma frequencia!", "error")
	end
end
addEvent('S_Frequencia', true)
addEventHandler('S_Frequencia', root, S_Frequencia)

function S_RadioConnect()
		setElementData(source, 'muted', false)
		geral.sNotify(source, "Radio comunicador foi ligado.", "info")
end
addEvent('S_RadioConnect', true)
addEventHandler('S_RadioConnect', root, S_RadioConnect)

function S_RadioDisconnect()
		removeElementData(source, 'frequencia') 
		setElementData(source, 'muted', true)
		setElementData(source, 'radinho', false)
		geral.sNotify(source, "Radio comunicador foi desligado.", "info")
end
addEvent('S_RadioDisconnect', true)
addEventHandler('S_RadioDisconnect', root, S_RadioDisconnect)

addEventHandler('onPlayerQuit', getRootElement(),
	function()
		if (getElementData(source, 'radinho') == true) then
			setElementData(source, 'radinho', false)
			setElementData(source, 'frequencia', 0)
		end
	end
);

addEventHandler("onPlayerWasted", root,
    function()
        if (getElementData(source, 'radinho') == true) then
		setElementData(source, 'frequencia', false)
		removeElementData(source, 'frequencia') 
		setElementData(source, 'muted', true)
		setElementData(source, 'radinho', false)
		end
    end
);