local generalLeaderboardSettings = require("src.settings.tabs.leaderboard.general.generalLeaderboardSettings")
local contentLeaderboardSettings = require("src.settings.tabs.leaderboard.content.contentLeaderboardSettings")
local lap = {}

-- Desenha contagem de voltas
---@param data leaderboardData
---@param lap number
---@param pos vec2
function lap.drawLapCount(data, lap, pos, color)
	if contentLeaderboardSettings.store.lapCountActive then
		ui.setCursor(pos)
		ui.dwriteTextAligned(
			tostring(lap + 1),
			18 * generalLeaderboardSettings.store.leaderboardScale,
			ui.Alignment.Center,
			ui.Alignment.Center,
			vec2(data.lapCountLenght, 30):scale(generalLeaderboardSettings.store.leaderboardScale),
			false,
			color
		)
		data.posX = data.posX + data.lapCountLenght
	end
end

-- Desenha tempo da última volta
---@param data leaderboardData
---@param time number
---@param pos vec2
function lap.drawLastLap(data, time, pos, color)
	if contentLeaderboardSettings.store.lastLapLeaderboardActive then
		local lastLapText
		if time == 0 then
			lastLapText = "-:--.---"
		else
			local minutes = time / 60E3
			local seconds = (minutes % 1) * 60
			local milliseconds = math.round((seconds % 1) * 1000)
			lastLapText = string.format("%d:%02d.%03d", minutes, seconds, milliseconds)
		end
		ui.setCursor(pos)
		ui.dwriteTextAligned(
			lastLapText,
			20 * generalLeaderboardSettings.store.leaderboardScale,
			ui.Alignment.Center,
			ui.Alignment.Center,
			vec2(data.lastLapLenght, 30):scale(generalLeaderboardSettings.store.leaderboardScale),
			false,
			color
		)
		data.posX = data.posX + data.lastLapLenght
	end
end

-- Desenha tempo da melhor volta
---@param data leaderboardData
---@param time number
---@param pos vec2
function lap.drawBestLap(data, time, pos, color)
	if contentLeaderboardSettings.store.bestLapLeaderboardActive then
		local bestLapText
		if time == 0 then
			bestLapText = "-:--.---"
		else
			local minutes = time / 60E3
			local seconds = (minutes % 1) * 60
			local milliseconds = math.round((seconds % 1) * 1000)
			bestLapText = string.format("%d:%02d.%03d", minutes, seconds, milliseconds)
		end
		ui.setCursor(pos)
		ui.dwriteTextAligned(
			bestLapText,
			20 * generalLeaderboardSettings.store.leaderboardScale,
			ui.Alignment.Center,
			ui.Alignment.Center,
			vec2(data.bestLapLenght, 30):scale(generalLeaderboardSettings.store.leaderboardScale),
			false,
			color
		)
		data.posX = data.posX + data.bestLapLenght
	end
end

return lap
