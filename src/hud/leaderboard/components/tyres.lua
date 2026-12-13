local generalLeaderboardSettings = require("src.settings.tabs.leaderboard.general.generalLeaderboardSettings")
local contentLeaderboardSettings = require("src.settings.tabs.leaderboard.content.contentLeaderboardSettings")

local tyres = {}

-- Desenha tipo de pneu
---@param data leaderboardData
---@param tyreName string
---@param pos vec2
function tyres.drawTyre(data, tyreName, pos, color)
	if contentLeaderboardSettings.store.tyreActive then
		ui.setCursor(pos)
		ui.dwriteTextAligned(
			tyreName,
			18 * generalLeaderboardSettings.store.leaderboardScale,
			ui.Alignment.Center,
			ui.Alignment.Center,
			vec2(data.tyreLenght, 30):scale(generalLeaderboardSettings.store.leaderboardScale),
			false,
			color
		)
		data.posX = data.posX + data.tyreLenght
	end
end

return tyres
