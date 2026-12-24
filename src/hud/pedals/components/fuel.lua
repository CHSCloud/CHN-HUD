local generalPedalsSettings = require("src.settings.tabs.pedals.gereral.gereralPedalsSettings")

local pedalsData = require("src.data.pedals.pedalsData")
local fuel = {}

---@param data pedalsData
---@return string
local function setFuel(data)
	local fuel = ""
	if generalPedalsSettings.store.fuelOption == 1 then
		if SELECTED_FUEL == 1 then
			fuel = string.format("%.1fL", math.max(0, MY_CAR.fuel))
		else
			fuel = string.format("%.1fgal", math.max(0, MY_CAR.fuel * 0.264172))
		end
	elseif generalPedalsSettings.store.fuelOption == 2 then
		local fuelPerLap
		if MY_CAR.fuelPerLap > 0 then
			fuelPerLap = MY_CAR.fuelPerLap
		elseif data.previousFuelPerLap > 0 then
			fuelPerLap = data.previousFuelPerLap
		else
			return string.format("--L")
		end

		if SELECTED_FUEL == 1 then
			fuel = string.format("%.1fL", fuelPerLap)
		else
			fuel = string.format("%.1fL", fuelPerLap * 0.264172)
		end
	else
		local fuelPerLap
		if MY_CAR.fuelPerLap > 0 then
			fuelPerLap = MY_CAR.fuelPerLap
		elseif data.previousFuelPerLap > 0 then
			fuelPerLap = data.previousFuelPerLap
		else
			return string.format("--")
		end

		if SELECTED_FUEL == 1 then
			fuel = string.format("%.1f", MY_CAR.fuel / fuelPerLap)
		else
			fuel = string.format("%.1f", (MY_CAR.fuel / fuelPerLap) * 0.264172)
		end
	end
	return fuel
end

---@param data pedalsData
function fuel.drawFuel(data)
	local fuelColor = COLOR.WHITE
	if MY_CAR.fuel < 5.005 then
		fuelColor = COLOR.RED_DARK
	elseif MY_CAR.fuel < 9.995 then
		fuelColor = COLOR.YELLOW_DARK
	end

	local fuelString = setFuel(data)
	local lenght = ui.measureDWriteText(fuelString, data.fontContentBottom).x
	pedalsData.setPositionContentBorder(
		data,
		generalPedalsSettings.store.fuelPos,
		vec2(lenght + 25 * generalPedalsSettings.store.pedalsScale, 20 * generalPedalsSettings.store.pedalsScale)
	)

	ui.setCursor(data.contentPositions[generalPedalsSettings.store.fuelPos][1] + vec2(22 * generalPedalsSettings.store.pedalsScale))
	ui.dwriteTextAligned(
		fuelString,
		data.fontContentBottom,
		ui.Alignment.Start,
		ui.Alignment.Center,
		vec2(lenght + 40, 20):scale(generalPedalsSettings.store.pedalsScale),
		false,
		fuelColor
	)

	ui.setCursor(data.contentPositions[generalPedalsSettings.store.fuelPos][1] + vec2(5, 2):scale(generalPedalsSettings.store.pedalsScale))
	if MY_CAR.fuel < 5.005 then
		if (4 * TIMER) % 2 >= 1 then
			ui.image("assets/pedals/Fuel.png", vec2(16, 16):scale(generalPedalsSettings.store.pedalsScale), fuelColor, ui.ImageFit.Fit)
		end
	else
		ui.image("assets/pedals/Fuel.png", vec2(16, 16):scale(generalPedalsSettings.store.pedalsScale), fuelColor, ui.ImageFit.Fit)
	end
end

return fuel
