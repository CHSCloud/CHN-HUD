local generalPedalsSettings = require("src.settings.tabs.pedals.gereral.gereralPedalsSettings")

local speed = {}

---@param data pedalsData
function speed.drawSpeed(data)
	data.contentMidle = 73 * generalPedalsSettings.store.pedalsScale
	data.fontSpeed = 20 * generalPedalsSettings.store.pedalsScale
	local speed
	if SELECTED_ESPEED == 1 then
		speed = string.format("%.0f", CAR.speedKmh)
	else
		speed = string.format("%.0f", CAR.speedKmh * 0.621371)
	end

	if generalPedalsSettings.store.gearActive then
		ui.setCursor(
			vec2(data.currentWindowWidth + 11 * generalPedalsSettings.store.pedalsScale, 41 * generalPedalsSettings.store.pedalsScale)
				+ vec2(0, data.contentTop)
		)
		ui.dwriteTextAligned(
			speed,
			data.fontSpeed,
			ui.Alignment.Center,
			ui.Alignment.Center,
			vec2(50, 30):scale(generalPedalsSettings.store.pedalsScale),
			false,
			COLOR.WHITE
		)
	else
		data.fontSpeed = 25 * generalPedalsSettings.store.pedalsScale
		ui.setCursor(
			vec2(data.currentWindowWidth + 11 * generalPedalsSettings.store.pedalsScale, 19 * generalPedalsSettings.store.pedalsScale)
				+ vec2(0, data.contentTop)
		)
		ui.dwriteTextAligned(
			speed,
			data.fontSpeed,
			ui.Alignment.Center,
			ui.Alignment.Center,
			vec2(50, 35):scale(generalPedalsSettings.store.pedalsScale),
			false,
			COLOR.WHITE
		)
	end
end

return speed
