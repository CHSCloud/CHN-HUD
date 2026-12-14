local language = require("language.language")
local slider = require("src.ui.selectors.slider")
local button = require("src.ui.buttons.button")
local toggleButton = require("src.ui.buttons.toggleButton")
local colorSelector = require("src.ui.selectors.colorSelector")

local trackMapSettings = {}

local defaultValues = {
	mapScale = 1.5,
	angle = 0,
	focus = false,
	zoom = 100,
	colorTrack = rgbm.from0255(0, 0, 0, 1),
	colorBorder = rgbm.from0255(255, 255, 255, 1),
	borderActive = true,
	borderLenght = 4,
	trackLenght = 10,
}

trackMapSettings.store = ac.storage(defaultValues)
trackMapSettings.isClockwise = false

local function resetToDefault()
	for key, value in pairs(defaultValues) do
		trackMapSettings.store[key] = value
	end
	trackMapSettings.store.colorTrack = rgbm.from0255(0, 0, 0, 1)
	trackMapSettings.store.colorBorder = rgbm.from0255(255, 255, 255, 1)
end

function trackMapSettings.mainWindow()
	local initPos = 110

	trackMapSettings.store.mapScale =
		slider.main(language.get("SIZE"), string.format("%.2f", trackMapSettings.store.mapScale), vec2(20, initPos), 250, trackMapSettings.store.mapScale, 1, 2)
	initPos = initPos + 50
	trackMapSettings.store.angle = math.floor(
		slider.main(language.get("ANGLE"), string.format("%.0f", trackMapSettings.store.angle), vec2(20, initPos), 250, trackMapSettings.store.angle, 0, 360)
	)
	initPos = initPos + 50
	trackMapSettings.store.trackLenght = math.floor(
		slider.main(
			language.get("TRACK_LENGHT"),
			string.format("%.0f", trackMapSettings.store.trackLenght),
			vec2(20, initPos),
			250,
			trackMapSettings.store.trackLenght,
			10,
			20
		)
	)
	initPos = initPos + 30

	if toggleButton.main("borderMap", vec2(20, initPos), trackMapSettings.store.borderActive, language.get("BORDER")) then
		trackMapSettings.store.borderActive = not trackMapSettings.store.borderActive
	end
	if trackMapSettings.store.borderActive then
		if trackMapSettings.store.borderLenght == -2 then
			trackMapSettings.store.borderLenght = 4
		end
		trackMapSettings.store.borderLenght = math.floor(
			slider.main("", string.format("%.0f", trackMapSettings.store.borderLenght), vec2(130, initPos + 2), 200, trackMapSettings.store.borderLenght, 2, 10)
		)
	else
		trackMapSettings.store.borderLenght = -2
	end

	initPos = initPos + 40
	if toggleButton.main("focus", vec2(20, initPos), trackMapSettings.store.focus, language.get("FOCUS")) then
		trackMapSettings.store.focus = not trackMapSettings.store.focus
	end
	if trackMapSettings.store.focus then
		trackMapSettings.store.zoom = math.floor(
			slider.main(
				language.get("ZOOM"),
				string.format("%.0f", trackMapSettings.store.zoom),
				vec2(130, initPos + 2),
				200,
				trackMapSettings.store.zoom,
				0,
				200,
				slider.PosText.Start
			)
		)
	end

	initPos = initPos + 30
	ui.setCursor(vec2(15, initPos))
	ui.dwriteDrawText(language.get("COLOR"), 12, vec2(20, initPos), COLOR.WHITE)

	initPos = initPos + 20
	trackMapSettings.store.colorTrack = colorSelector.main(language.get("TRACK"), trackMapSettings.store.colorTrack, vec2(20, initPos))
	initPos = initPos + 30
	trackMapSettings.store.colorBorder = colorSelector.main(language.get("BORDER"), trackMapSettings.store.colorBorder, vec2(20, initPos))
	initPos = initPos + 30

	if button.main(vec2(20, initPos), language.get("RESET_DEFAULT")) then
		resetToDefault()
	end
end

return trackMapSettings
