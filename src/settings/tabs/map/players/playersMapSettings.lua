local language = require("language.language")
local slider = require("src.ui.selectors.slider")
local button = require("src.ui.buttons.button")
local colorSelector = require("src.ui.selectors.colorSelector")

local playersMapSettings = {}

local defaultValues = {
	colorEnemies = rgbm.from0255(255, 255, 255, 1),
	colorFocusedCar = rgbm.from0255(255, 116, 0, 1),
	colorExternalEnemies = rgbm.from0255(0, 0, 0, 1),
	colorExternalFocusedCar = rgbm.from0255(0, 0, 0, 1),
	focusedCarLenght = 10,
	enemiesLenght = 10,
}

playersMapSettings.store = ac.storage(defaultValues)

local function resetToDefault()
	for key, value in pairs(defaultValues) do
		playersMapSettings.store[key] = value
	end
	playersMapSettings.store.colorEnemies = rgbm.from0255(255, 255, 255, 1)
	playersMapSettings.store.colorFocusedCar = rgbm.from0255(255, 116, 0, 1)
	playersMapSettings.store.colorExternalFocusedCar = rgbm.from0255(0, 0, 0, 1)
	playersMapSettings.store.colorExternalEnemies = rgbm.from0255(0, 0, 0, 1)
end

function playersMapSettings.mainWindow()
	local initPos = 110
	playersMapSettings.store.focusedCarLenght = math.floor(
		slider.main(
			language.get("FOCUSED_CAR_LENGHT"),
			string.format("%.0f", playersMapSettings.store.focusedCarLenght),
			vec2(20, initPos),
			200,
			playersMapSettings.store.focusedCarLenght,
			5,
			15
		)
	)
	initPos = initPos + 50
	playersMapSettings.store.enemiesLenght = math.floor(
		slider.main(
			language.get("ENEMIES_LENGHT"),
			string.format("%.0f", playersMapSettings.store.enemiesLenght),
			vec2(20, initPos),
			200,
			playersMapSettings.store.enemiesLenght,
			5,
			15
		)
	)

	initPos = initPos + 30
	ui.setCursor(vec2(20, initPos))
	ui.dwriteDrawText(language.get("FOCUSED_CAR_COLOR"), 12, vec2(20, initPos), COLOR.WHITE)
	initPos = initPos + 20
	playersMapSettings.store.colorFocusedCar =
		colorSelector.main(language.get("INTERNAL"), playersMapSettings.store.colorFocusedCar, vec2(20, initPos), "##InternalFocused")
	playersMapSettings.store.colorExternalFocusedCar =
		colorSelector.main(language.get("BORDER"), playersMapSettings.store.colorExternalFocusedCar, vec2(100, initPos), "##BorderFocused")

	initPos = initPos + 35
	ui.setCursor(vec2(20, initPos))
	ui.dwriteDrawText(language.get("ENEMIES_COLOR"), 12, vec2(20, initPos), COLOR.WHITE)
	initPos = initPos + 20
	playersMapSettings.store.colorEnemies =
		colorSelector.main(language.get("INTERNAL"), playersMapSettings.store.colorEnemies, vec2(20, initPos), "##InternalEnemies")
	playersMapSettings.store.colorExternalEnemies =
		colorSelector.main(language.get("BORDER"), playersMapSettings.store.colorExternalEnemies, vec2(100, initPos), "##BorderEnemies")
	initPos = initPos + 35

	if button.main(vec2(20, initPos), language.get("RESET_DEFAULT")) then
		resetToDefault()
	end
end

return playersMapSettings
