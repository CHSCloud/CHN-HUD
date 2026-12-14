local language = require("language.language")
local tab = require("src.ui.buttons.tab")
local trackMapSettings = require("src.settings.tabs.map.track.trackMapSettings")
local featuresMapSettings = require("src.settings.tabs.map.features.featuresMapSettings")
local sectionsMapSettings = require("src.settings.tabs.map.sections.sectionsMapSettings")
local playersMapSettings = require("src.settings.tabs.map.players.playersMapSettings")

local mapSettings = {}

function mapSettings.mapSettings()
	local id = "mapTab"
	tab.tabStart(id, vec2(5, 52))
	tab.item(id, language.get("TRACK"), trackMapSettings.mainWindow)
	tab.item(id, language.get("FEATURES_OF_TRACK"), featuresMapSettings.mainWindow)
	tab.item(id, language.get("SECTIONS"), sectionsMapSettings.mainWindow)
	tab.item(id, language.get("PLAYERS"), playersMapSettings.mainWindow)
	tab.tabEnd(id)
end

return mapSettings
