local generalPedalsSettings = require("src.settings.tabs.pedals.gereral.gereralPedalsSettings")

local abs = {}

---@param data pedalsData
function abs.drawABS(data)
	data.contentMidle = 73 * generalPedalsSettings.store.pedalsScale
	local absBackgroundSize = vec2(76 * generalPedalsSettings.store.pedalsScale, data.currentWindowHeight)

	ui.setCursor(vec2(data.currentWindowWidth - 9 * generalPedalsSettings.store.pedalsScale, -4 * generalPedalsSettings.store.pedalsScale + data.contentTop))
	if CAR.absInAction then
		ui.image("assets/pedals/ABS.png", vec2(80, 80):scale(generalPedalsSettings.store.pedalsScale), COLOR.RED, ui.ImageFit.Fit)
	else
		ui.image("assets/pedals/ABS.png", vec2(80, 80):scale(generalPedalsSettings.store.pedalsScale), COLOR.GRAY_BG, ui.ImageFit.Fit)
	end

	data.currentWindowWidth = data.currentWindowWidth + absBackgroundSize.x
end

return abs
