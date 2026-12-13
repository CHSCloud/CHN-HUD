---@class fuelData
---@field windowWidth number
---@field windowHeight number
---@field fontTitle number
---@field fontContent number
---@field previousFuelPerLap number
local fuelData = {}

---@return fuelData
function fuelData.new()
	---@diagnostic disable-next-line: undefined-field
	local previousFuelPerLap = ac.storage(ac.getTrackName() .. ac.getCarID(0) .. "previousFuelPerLap", nil):get()
	previousFuelPerLap = tonumber(previousFuelPerLap) or 0

	return {
		windowWidth = 0,
		windowHeight = 0,
		fontTitle = 16,
		fontContent = 10,
		previousFuelPerLap = previousFuelPerLap,
	}
end

return fuelData
