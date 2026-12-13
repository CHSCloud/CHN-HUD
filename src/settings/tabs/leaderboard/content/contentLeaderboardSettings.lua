local language = require("language.language")
local toggleButton = require("src.ui.buttons.toggleButton")
local droplist = require("src.ui.selectors.droplist")
local button = require("src.ui.buttons.button")

local contentLeaderboardSettings = {}

local defaultValues = {
	nationActive = true,
	logoActive = true,
	tyreActive = true,
	tyrePos = 1,
	lapCountActive = true,
	lapCountPos = 2,
	lastLapLeaderboardActive = true,
	lastLapPos = 3,
	bestLapLeaderboardActive = true,
	bestLapPos = 4,
	gapActive = true,
	gapPos = 5,
	intActive = true,
	intPos = 6,
	overtakeArrowsActive = true,
	overtakeArrowsPos = 7,
	statusActive = true,
	statusPos = 8,
	focusedCarActive = true,
	titlesActive = true,
}

contentLeaderboardSettings.store = ac.storage(defaultValues)

local function resetToDefault()
	for key, value in pairs(defaultValues) do
		contentLeaderboardSettings.store[key] = value
	end
end

local function invertPositions(store, keyActive, oldPos, newPos)
	local positionKeys = {
		"tyrePos",
		"lapCountPos",
		"lastLapPos",
		"bestLapPos",
		"gapPos",
		"intPos",
		"overtakeArrowsPos",
		"statusPos",
	}
	for _, key in ipairs(positionKeys) do
		if key ~= keyActive and store[key] == newPos then
			store[key] = oldPos
		end
	end
end

local function changePosition(store, id, text, pos, activeKey, positionKey, positions)
	local old = store[positionKey]
	store[positionKey] = droplist.main(id, " |  " .. language.get("POSITION"), pos, 60, store[positionKey], positions, droplist.PosText.Start)
	if old ~= store[positionKey] then
		invertPositions(store, activeKey, old, store[positionKey])
	end
end

function contentLeaderboardSettings.mainWindow()
	local store = contentLeaderboardSettings.store
	local pos = vec2(20, 90)
	local positions = { "1", "2", "3", "4", "5", "6", "7", "8" }

	ui.dwriteDrawText(language.get("CONTENT"), 12, vec2(pos.x - 5, pos.y), COLOR.WHITE)
	pos.y = pos.y + 25

	if toggleButton.main("logoToggle", pos, store.logoActive, "Logo") then
		store.logoActive = not store.logoActive
	end
	pos.y = pos.y + 40

	if toggleButton.main("nationToggle", pos, store.nationActive, "Nation") then
		store.nationActive = not store.nationActive
	end
	pos.y = pos.y + 40

	if toggleButton.main("tyresToggle", pos, store.tyreActive, language.get("TYRES")) then
		store.tyreActive = not store.tyreActive
	end
	changePosition(
		store,
		"##tyrePos",
		language.get("TYRES"),
		vec2(pos.x + ui.measureDWriteText(language.get("TYRES"), 12).x + 55, pos.y - 2),
		"tyrePos",
		"tyrePos",
		positions
	)
	pos.y = pos.y + 40

	if toggleButton.main("lapsToggle", pos, store.lapCountActive, language.get("LAP_COUNT")) then
		store.lapCountActive = not store.lapCountActive
	end
	changePosition(
		store,
		"##lapCountPos",
		language.get("LAP_COUNT"),
		vec2(pos.x + ui.measureDWriteText(language.get("LAP_COUNT"), 12).x + 55, pos.y - 2),
		"lapCountPos",
		"lapCountPos",
		positions
	)
	pos.y = pos.y + 40

	if toggleButton.main("lastLapToggle", pos, store.lastLapLeaderboardActive, language.get("LAST_LAP_TIME")) then
		store.lastLapLeaderboardActive = not store.lastLapLeaderboardActive
	end
	changePosition(
		store,
		"##lastLapPos",
		language.get("LAST_LAP_TIME"),
		vec2(pos.x + ui.measureDWriteText(language.get("LAST_LAP_TIME"), 12).x + 55, pos.y - 2),
		"lastLapPos",
		"lastLapPos",
		positions
	)
	pos.y = pos.y + 40

	if toggleButton.main("bestLapToggle", pos, store.bestLapLeaderboardActive, language.get("BEST_LAP_TIME")) then
		store.bestLapLeaderboardActive = not store.bestLapLeaderboardActive
	end
	changePosition(
		store,
		"##bestLapPos",
		language.get("BEST_LAP_TIME"),
		vec2(pos.x + ui.measureDWriteText(language.get("BEST_LAP_TIME"), 12).x + 55, pos.y - 2),
		"bestLapPos",
		"bestLapPos",
		positions
	)
	pos.y = pos.y + 40

	if toggleButton.main("statusToggle", pos, store.statusActive, language.get("PLAYER_STATUS")) then
		store.statusActive = not store.statusActive
	end
	changePosition(
		store,
		"##statusPos",
		language.get("PLAYER_STATUS"),
		vec2(pos.x + ui.measureDWriteText(language.get("PLAYER_STATUS"), 12).x + 55, pos.y - 2),
		"statusPos",
		"statusPos",
		positions
	)
	pos.y = pos.y + 40

	if toggleButton.main("gapToggle", pos, store.gapActive, "Gap") then
		store.gapActive = not store.gapActive
	end
	changePosition(store, "##gapPos", "Gap", vec2(pos.x + ui.measureDWriteText("Gap", 12).x + 55, pos.y - 2), "gapPos", "gapPos", positions)
	pos.y = pos.y + 40

	if toggleButton.main("intToggle", pos, store.intActive, language.get("INT")) then
		store.intActive = not store.intActive
	end
	changePosition(
		store,
		"##intPos",
		language.get("INT"),
		vec2(pos.x + ui.measureDWriteText(language.get("INT"), 12).x + 55, pos.y - 2),
		"intPos",
		"intPos",
		positions
	)
	pos.y = pos.y + 40

	if toggleButton.main("overtakeToggle", pos, store.overtakeArrowsActive, language.get("OVERTAKING_ARROWS")) then
		store.overtakeArrowsActive = not store.overtakeArrowsActive
	end
	changePosition(
		store,
		"##overtakeArrowsPos",
		language.get("OVERTAKING_ARROWS"),
		vec2(pos.x + ui.measureDWriteText(language.get("OVERTAKING_ARROWS"), 12).x + 55, pos.y - 2),
		"overtakeArrowsPos",
		"overtakeArrowsPos",
		positions
	)
	pos.y = pos.y + 40

	ui.dwriteDrawText(language.get("OTHERS"), 12, vec2(pos.x - 5, pos.y), COLOR.WHITE)
	pos.y = pos.y + 25
	if toggleButton.main("focusedCarToggle", pos, store.focusedCarActive, language.get("ALWAYS_FOCUSED_CAR")) then
		store.focusedCarActive = not store.focusedCarActive
	end

	pos.y = pos.y + 40
	if toggleButton.main("titlesLeaderBoardToggle", pos, store.titlesActive, language.get("SHOW_TITLES")) then
		store.titlesActive = not store.titlesActive
	end
	pos.y = pos.y + 40
	if button.main(vec2(20, pos.y), language.get("RESET_DEFAULT")) then
		resetToDefault()
	end
end

return contentLeaderboardSettings
