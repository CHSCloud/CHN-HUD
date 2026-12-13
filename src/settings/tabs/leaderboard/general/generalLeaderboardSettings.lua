local language = require("language.language")
local button = require("src.ui.buttons.button")
local slider = require("src.ui.selectors.slider")

local generalLeaderboardSettings = {}

local defaultValues = {
	leaderboardScale = 1,
	numDrivers = 10,
}

generalLeaderboardSettings.store = ac.storage(defaultValues)

local function resetToDefault()
	for key, value in pairs(defaultValues) do
		generalLeaderboardSettings.store[key] = value
	end
end

function generalLeaderboardSettings.mainWindow()
	local posY = 120

	generalLeaderboardSettings.store.leaderboardScale = slider.main(
		language.get("SIZE"),
		string.format("%.2f", generalLeaderboardSettings.store.leaderboardScale),
		vec2(20, posY),
		250,
		generalLeaderboardSettings.store.leaderboardScale,
		0.7,
		2
	)
	posY = posY + 50

	generalLeaderboardSettings.store.numDrivers = math.floor(
		slider.main(
			language.get("NUM_DRIVERS"),
			string.format("%i", generalLeaderboardSettings.store.numDrivers),
			vec2(20, posY),
			250,
			generalLeaderboardSettings.store.numDrivers,
			1,
			20
		)
	)

	posY = posY + 40

	if button.main(vec2(20, posY), language.get("RESET_DEFAULT")) then
		resetToDefault()
	end
end

return generalLeaderboardSettings
