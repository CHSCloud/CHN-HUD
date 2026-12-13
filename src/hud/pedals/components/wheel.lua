local generalPedalsSettings = require("src.settings.tabs.pedals.gereral.gereralPedalsSettings")

local wheel = {}

---@param data pedalsData
function wheel.drawWheel(data)
	local wheelBackgroundSize = vec2(55 * generalPedalsSettings.store.pedalsScale, data.currentWindowHeight)
	data.contentMidle = 73 * generalPedalsSettings.store.pedalsScale

	local p1 = data.currentWindowWidth - 4 * generalPedalsSettings.store.pedalsScale
	local p2 = 1 * generalPedalsSettings.store.pedalsScale + data.contentTop
	local width = 65 * generalPedalsSettings.store.pedalsScale
	local height = 72 * generalPedalsSettings.store.pedalsScale
	if generalPedalsSettings.store.wheelType == 1 then
		local thickness = 7 * generalPedalsSettings.store.pedalsScale
		local length = 5 * generalPedalsSettings.store.pedalsScale
		ui.beginRotation()
		ui.drawCircle(vec2(p1 + (width / 2), p2 + (height / 2)), width / 2 - thickness, COLOR.GRAY_BG, 50, thickness)
		ui.drawRectFilled(
			vec2(p1 + (width / 2) - length, p2 + thickness),
			vec2(p1 + (width / 2) + length, p2 + 15 * generalPedalsSettings.store.pedalsScale),
			COLOR.YELLOW_DARK,
			2 * generalPedalsSettings.store.pedalsScale
		)
		ui.endRotation(90 - CAR.steer)
	else
		ui.setCursor(vec2(p1, p2))
		ui.beginRotation()
		ui.image("assets/pedals/wheels/" .. generalPedalsSettings.wheels[generalPedalsSettings.store.wheelType], vec2(width, height), ui.ImageFit.Fit)
		ui.endRotation(90 - CAR.steer)
	end

	data.currentWindowWidth = data.currentWindowWidth + wheelBackgroundSize.x + 12 * generalPedalsSettings.store.pedalsScale + data.barSpace
end

return wheel
