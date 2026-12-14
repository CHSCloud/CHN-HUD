local generalPedalsSettings = require("src.settings.tabs.pedals.gereral.gereralPedalsSettings")

local pedalsData = require("src.data.pedals.pedalsData")
local brakeBias = {}

---@param data pedalsData
function brakeBias.drawBrakeBias(data)
	local brakeBiasString = string.format("%.1f", CAR.brakeBias * 100)
	local lenght = ui.measureDWriteText(brakeBiasString, data.fontContentBottom).x
	
	pedalsData.setPositionContentBorder(
		data,
		generalPedalsSettings.store.brakebiasPos,
		vec2(lenght + 28 * generalPedalsSettings.store.pedalsScale, 20 * generalPedalsSettings.store.pedalsScale)
	)

	ui.setCursor(data.contentPositions[generalPedalsSettings.store.brakebiasPos][1] + vec2(23) * generalPedalsSettings.store.pedalsScale)
	
	ui.dwriteTextAligned(
		brakeBiasString,
		data.fontContentBottom,
		ui.Alignment.Start,
		ui.Alignment.Center,
		vec2(lenght + 40, 20):scale(generalPedalsSettings.store.pedalsScale),
		false,
		COLOR.WHITE
	)

	ui.setCursor(data.contentPositions[generalPedalsSettings.store.brakebiasPos][1] + vec2(4, 2) * generalPedalsSettings.store.pedalsScale)
	ui.image("assets/pedals/BrakeBias.png", vec2(16, 16):scale(generalPedalsSettings.store.pedalsScale), ui.ImageFit.Fit)
end

return brakeBias
