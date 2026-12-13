local language = require("language.language")
local tab = require("src.ui.buttons.tab")
local generalLeaderboardSettings = require("src.settings.tabs.leaderboard.general.generalLeaderboardSettings")
local contentLeaderboardSettings = require("src.settings.tabs.leaderboard.content.contentLeaderboardSettings")

local leaderboardSettings = {}

function leaderboardSettings.leaderboardSettings()
	local id = "leaderTab"
	tab.tabStart(id, vec2(5, 52))
	tab.item(id, language.get("GENERAL"), function()
		generalLeaderboardSettings.mainWindow()
	end)
	tab.item(id, language.get("CONTENT"), function()
		contentLeaderboardSettings.mainWindow()
	end)
	tab.tabEnd(id)
end

return leaderboardSettings
