local language = require("language.language")
local utils = require("common.utils")
local button = require("src.ui.buttons.button")
local droplist = require("src.ui.selectors.droplist")
local slider = require("src.ui.selectors.slider")
local radarSettings = {}

local defaultValues = {
	radarScale = 1,
	radarRange = 30,
}

radarSettings.store = ac.storage(defaultValues)

local function resetToDefault()
	for key, value in pairs(defaultValues) do
		radarSettings.store[key] = value
	end
end

function radarSettings.radarSettings()
	local initPos = 75
	radarSettings.store.radarScale =
		slider.main(language.get("SIZE"), string.format("%.2f", radarSettings.store.radarScale), vec2(20, initPos), 250, radarSettings.store.radarScale, 0.7, 3)

	initPos = initPos + 60
	radarSettings.store.radarRange = math.floor(slider.main(
		language.get("RADAR_RANGE"),
		string.format("%.0fm", radarSettings.store.radarRange),
		vec2(20, initPos),
		250,
		radarSettings.store.radarRange,
		20,
		60
	))

    initPos = initPos + 40
    if button.main(vec2(20, initPos), language.get("RESET_DEFAULT")) then
		resetToDefault()
	end
end

return radarSettings
