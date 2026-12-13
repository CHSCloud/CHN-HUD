local language = require("language.language")
local tab = require("src.ui.buttons.tab")
local generalPedalsSettings = require("src.settings.tabs.pedals.gereral.gereralPedalsSettings")
local pedalsConfigurationSettings = require("src.settings.tabs.pedals.pedalsConfiguration.pedalsConfigurationSettings")
local telemetrySettings = require("src.settings.tabs.pedals.telemetry.telemetrySettings")

local pedals = {}

function pedals.mainWindow()
	local id = "pedalsTab"
	tab.tabStart(id, vec2(5, 52))
	tab.item(id, language.get("GENERAL"), generalPedalsSettings.mainWindow)
	tab.item(id, "Pedals configuration", pedalsConfigurationSettings.mainWindow)
	tab.item(id, language.get("TELEMETRY"), telemetrySettings.mainWindow)
	tab.tabEnd(id)
end

return pedals
