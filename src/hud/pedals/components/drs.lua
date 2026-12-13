local generalPedalsSettings = require("src.settings.tabs.pedals.gereral.gereralPedalsSettings")

local pedalsData = require("src.data.pedals.pedalsData")
local drs = {}

---@param data pedalsData
function drs.drawDRSActivation(data)
	local size = vec2(55, 22):scale(generalPedalsSettings.store.pedalsScale)
	pedalsData.setPositionContentBorder(data, generalPedalsSettings.store.drsPos, size)
	ui.setCursor(data.contentPositions[generalPedalsSettings.store.drsPos][1])

	ui.setCursor(data.contentPositions[generalPedalsSettings.store.drsPos][1] + vec2(24, 4):scale(generalPedalsSettings.store.pedalsScale))
	ui.dwriteTextAligned(
		"DRS",
		11 * generalPedalsSettings.store.pedalsScale,
		ui.Alignment.Start,
		ui.Alignment.Center,
		vec2(30, 14):scale(generalPedalsSettings.store.pedalsScale),
		false,
		COLOR.WHITE
	)
	local color
	if CAR.drsAvailable then
		if data.initDRSActivation == 0 then
			data.initDRSActivation = TIMER
		end
		if TIMER - data.initDRSActivation < 4 then
			if (4 * TIMER) % 2 >= 1 then
				color = COLOR.GREEN
			else
				color = COLOR.GRAY_BG
			end
		else
			color = COLOR.GREEN
		end
	else
		data.initDRSActivation = 0
		color = COLOR.GRAY_BG
	end
	ui.drawCircleFilled(
		data.contentPositions[generalPedalsSettings.store.drsPos][1] + vec2(15, 11):scale(generalPedalsSettings.store.pedalsScale),
		7 * generalPedalsSettings.store.pedalsScale,
		color,
		20 * generalPedalsSettings.store.pedalsScale
	)
end

return drs
