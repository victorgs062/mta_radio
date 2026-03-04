local screen = {guiGetScreenSize()} 
local x, y = (screen[1]/1920) , (screen[2]/1080) 

local RobotoCondensedRegular16 = dxCreateFont('files/fonts/RobotoCondensed-Regular.ttf', 16)

local select = 0 local edits = {} local select = false
local range = 16 local talking = false local mutado = false

painel = {}
painel["pagina"] = 0

-- Painel do Rádio
-- Controla animação de entrada e mudança de páginas
function dxRadio()
	local alpha = interpolateBetween(0, 0, 0, 255, 0, 0, ((getTickCount() - startdegrade) / 2000), 'Linear')
	local animY, _, _ = interpolateBetween(1920, 0, 0, 0, 0, 0, ((getTickCount() - start) / 1000), "Linear")
	if (painel["pagina"] == 0) then
	dxDrawImage(x * 1344, y * (633+animY), x * 276, y * 447, 'files/images/RadioOff.png', 0, 0, 0, tocolor(255, 255, 255, alpha), false)
	dxDrawText(select == 1 and "#E7E7E7"..guiGetText(edits[1]) or "#E7E7E7"..guiGetText(edits[1]).." #AED2B6MHz", x * 1415, y * (1015+animY), x * (106+1415), y * (45+1015), tocolor(255, 255, 255, alpha), 1.00, RobotoCondensedRegular16, "left", "center", false, false, false, true, false)
	elseif (painel["pagina"] == 1) then
	dxDrawImage(x * 1344, y * (633+animY), x * 276, y * 447, 'files/images/RadioOn.png', 0, 0, 0, tocolor(255, 255, 255, alpha), false)
	dxDrawText("#E7E7E7"..(getElementData(localPlayer, 'frequencia') or 0).." #AED2B6MHz", x * 1401, y * (969+animY), x * (165+1401), y * (45+969), tocolor(255, 255, 255, alpha), 1.00, RobotoCondensedRegular16, "center", "center", false, false, false, true, false)
	end
end

-- Ativa animação e som ao pressionar "Z"
local function function_radinho(button, state)
	if (state == 'down') then
		if (getElementData(localPlayer, 'radinho') == true) then
			if (getElementData(localPlayer, 'muted') == false) then
				playSound('files/sounds/inicio.ogg')
				talking = true
			end
		end
	elseif (state == 'up') then
		if (getElementData(localPlayer, 'radinho') == true) then
			if (getElementData(localPlayer, 'muted') == false) then
				playSound('files/sounds/final.ogg')
				talking = false
			end
		end
	end
end
bindKey('z', 'down', function_radinho)
bindKey('z', 'up', function_radinho)

function openRadio()
	if not isEventHandlerAdded('onClientRender', root, dxRadio) then 
		start = getTickCount()
		startdegrade = getTickCount()
		addEventHandler('onClientRender', root, dxRadio)
		EditBox('add')
	else
		removeEventHandler('onClientRender', root, dxRadio)
		EditBox('destroy')
	end
end
addEvent('S_PainelRadio', true)
addEventHandler('S_PainelRadio', root, openRadio)

function BindRadio()
	if config['open bind'] == true then
	triggerServerEvent('S_OpenRadio', localPlayer, localPlayer)
	end
end
bindKey(config['bind'], 'down', BindRadio)

function ComandoRadio()
	if config['open command'] == true then
	triggerServerEvent('S_OpenRadio', localPlayer, localPlayer)
	end
end
addCommandHandler ( config['command'], ComandoRadio )

function clickCursor(b,s)
	if (b == 'left') and (s == 'down') then 
		if isEventHandlerAdded('onClientRender', root, dxRadio) then 
			select = 0
			if (painel["pagina"] == 0) then
			if isMouseInPosition(x * 1401, y * 1015, x * 120, y * 45) then 
				if guiEditSetCaretIndex(edits[1], string.len(guiGetText(edits[1]))) then
					guiBringToFront(edits[1])
					guiSetInputMode('no_binds_when_editing')
					select = 1
					if guiGetText(edits[1]) == '0' then 
						guiSetText(edits[1], '')
					end
				end
			elseif isMouseInPosition(x * 1521, y * 1015, x * 45, y * 45) then 
				triggerServerEvent('S_Frequencia', localPlayer, guiGetText(edits[1]))
				painel["pagina"] = 1
				startdegrade = getTickCount()
				if mutado == true then 
					setElementData(localPlayer, 'radinho', false)
				else 
					setElementData(localPlayer, 'radinho', true)
				end
				triggerServerEvent('S_RadioConnect', localPlayer)
			end
			elseif (painel["pagina"] == 1) then 
				if isMouseInPosition(x * 1401, y * 1029, x * 165, y * 31) then 
					painel["pagina"] = 0	
					startdegrade = getTickCount()
					if mutado == true then 
					setElementData(localPlayer, 'radinho', false)
					else 
					setElementData(localPlayer, 'radinho', true)
					end
					triggerServerEvent('S_RadioDisconnect', localPlayer)
				end
			end
		end
	end
end
addEventHandler('onClientClick', root, clickCursor)

local table_anim = {
	[5] = {0, 0, -30};
	[32] = {-30, -30, 50};
	[33] = {0, -160, 0};
	[34] = {-120, 0, 0};
}

addEventHandler('onClientPedsProcessed', getRootElement(),
	function()
		if (talking == true) then
			for i, v in pairs(table_anim) do
				setElementBoneRotation(localPlayer, i, v[1], v[2], v[3])
			end
			updateElementRpHAnim(localPlayer)
		end
	end
)

function isMouseInPosition(x,y,w,h)
	if isCursorShowing() then
		local sx,sy = guiGetScreenSize()
		local cx,cy = getCursorPosition()
		local cx,cy = (cx*sx),(cy*sy)
		if (cx >= x and cx <= x+w) and (cy >= y and cy <= y+h) then
			return true
		end
	end
end

function isEventHandlerAdded( sEventName, pElementAttachedTo, func )
    if type(sEventName) == 'string' and isElement(pElementAttachedTo) and type(func) == 'function' then
        local aAttachedFunctions = getEventHandlers(sEventName, pElementAttachedTo)
        if type( aAttachedFunctions ) == 'table' and #aAttachedFunctions > 0 then
            for i, v in ipairs( aAttachedFunctions ) do
                if v == func then
                    return true
                end
            end
        end
    end
    return false
end

function EditBox(tipo)
    if tipo == 'destroy' then
        if isElement(edits[1]) then 
            destroyElement(edits[1])
        end
    elseif tipo == 'add' then
        edits[1] = guiCreateEdit(-1000, -1000, 325, 50, '0', false)
        guiEditSetMaxLength(edits[1], 3)
        guiSetProperty(edits[1], 'ValidationString', '[0-9]*')
	end 
end