local generalLeaderboardSettings = require("src.settings.tabs.leaderboard.general.generalLeaderboardSettings")
local contentLeaderboardSettings = require("src.settings.tabs.leaderboard.content.contentLeaderboardSettings")
local language = require("language.language")
local titles = {}

---@param title string
---@param data leaderboardData
---@param textLenght number
local function drawTitle(title, data, textLenght)
	ui.setCursor(vec2(data.posX, 0):scale(generalLeaderboardSettings.store.leaderboardScale))
	ui.dwriteTextAligned(
		title,
		18 * generalLeaderboardSettings.store.leaderboardScale,
		ui.Alignment.Center,
		ui.Alignment.Center,
		vec2(textLenght, data.posY):scale(generalLeaderboardSettings.store.leaderboardScale),
		false,
		COLOR.BLACK
	)
	data.posX = data.posX + textLenght
end

---@param data leaderboardData
function titles.drawTitles(data)
	ui.drawRectFilled(
		vec2(0, 0),
		vec2(data.currentWindowSize.x, 35 * generalLeaderboardSettings.store.leaderboardScale),
		COLOR.WHITE,
		5 * generalLeaderboardSettings.store.leaderboardScale,
		ui.CornerFlags.Top
	)
	data.posX = data.positionLenght
	data.posY = 35
	ui.setCursor(vec2(7, 0):scale(generalLeaderboardSettings.store.leaderboardScale))
	ui.dwriteTextAligned(
		"Pos",
		18 * generalLeaderboardSettings.store.leaderboardScale,
		ui.Alignment.Center,
		ui.Alignment.Center,
		vec2(35, data.posY):scale(generalLeaderboardSettings.store.leaderboardScale),
		false,
		COLOR.BLACK
	)

	ui.setCursor(vec2(90, 0):scale(generalLeaderboardSettings.store.leaderboardScale))
	ui.dwriteTextAligned(
		language.get("NAME"),
		18 * generalLeaderboardSettings.store.leaderboardScale,
		ui.Alignment.Start,
		ui.Alignment.Center,
		vec2(data.nameLenght, data.posY):scale(generalLeaderboardSettings.store.leaderboardScale),
		false,
		COLOR.BLACK
	)

	for index = 1, 8, 1 do
		if index == contentLeaderboardSettings.store.tyrePos and contentLeaderboardSettings.store.tyreActive then
			drawTitle(language.get("TYRES"), data, data.tyreLenght)
		elseif index == contentLeaderboardSettings.store.lapCountPos and contentLeaderboardSettings.store.lapCountActive then
			drawTitle(language.get("LAPS"), data, data.lapCountLenght)
		elseif index == contentLeaderboardSettings.store.lastLapPos and contentLeaderboardSettings.store.lastLapLeaderboardActive then
			drawTitle(language.get("LAST"), data, data.lastLapLenght)
		elseif index == contentLeaderboardSettings.store.bestLapPos and contentLeaderboardSettings.store.bestLapLeaderboardActive then
			drawTitle(language.get("BEST"), data, data.bestLapLenght)
		elseif index == contentLeaderboardSettings.store.gapPos and contentLeaderboardSettings.store.gapActive then
			drawTitle(language.get("GAP"), data, data.gapLenght)
		elseif index == contentLeaderboardSettings.store.intPos and contentLeaderboardSettings.store.intActive then
			drawTitle(language.get("INT"), data, data.intLenght)
		elseif index == contentLeaderboardSettings.store.overtakeArrowsPos and contentLeaderboardSettings.store.overtakeArrowsActive then
			data.posX = data.posX + data.overtakingLenght
		elseif index == contentLeaderboardSettings.store.statusPos and contentLeaderboardSettings.store.statusActive then
			drawTitle(language.get("STATUS"), data, data.statusLenght)
		end
	end
end

return titles
