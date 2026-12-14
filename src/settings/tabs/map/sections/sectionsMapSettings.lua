local language = require("language.language")
local toggleButton = require("src.ui.buttons.toggleButton")
local droplist = require("src.ui.selectors.droplist")
local slider = require("src.ui.selectors.slider")
local colorSelector = require("src.ui.selectors.colorSelector")
local sectionPanel = require("src.ui.panels.sectionPanel")
local button = require("src.ui.buttons.button")
local utils = require("common.utils")
local trackMapSettings = require("src.settings.tabs.map.track.trackMapSettings")

local sectionsMapSettings = {}

local defaultValues = {
	sectionsTrackActive = false,
	resetSectionsINI = false,
	trackSectionsEdited = false,
	sectionsType = 1,
	sectionsLenght = 7,
	sectionsBgColor = rgbm.from0255(0, 0, 0, 1),
	sectionsTextColor = rgbm.from0255(255, 255, 255, 1),
}

sectionsMapSettings.store = ac.storage(defaultValues)

local function resetToDefault()
	for key, value in pairs(defaultValues) do
		if key ~= "sectionsTrackActive" then
			sectionsMapSettings.store[key] = value
		end
	end
	sectionsMapSettings.store.sectionsBgColor = rgbm.from0255(0, 0, 0, 1)
	sectionsMapSettings.store.sectionsTextColor = rgbm.from0255(255, 255, 255, 1)
end

local function sectionData(i, text, progress, position)
	local worldLeft = ac.trackCoordinateToWorld(vec3(1, 0, tonumber(progress)))
	local worldCenter = ac.trackCoordinateToWorld(vec3(0, 0, tonumber(progress)))
	local worldRight = ac.trackCoordinateToWorld(vec3(-1, 0, tonumber(progress)))
	return {
		number = tostring(i),
		name = string.replace(text, "\\n", "\n"),
		left = vec2(worldLeft.x, worldLeft.z),
		center = vec2(worldCenter.x, worldCenter.z),
		right = vec2(worldRight.x, worldRight.z),
		position = position,
		namePosition = nil,
	}
end

function sectionsMapSettings.resetSectionsINI()
	local trackSections = {}
	local filePath = ac.getFolder(ac.FolderID.ACApps) .. "\\lua\\CHN-HUD\\user\\trackSections\\" .. ac.getTrackName() .. ".ini"
	if not io.fileExists(filePath) then
		io.save(filePath, "")
	end
	local userSectionsINI = ac.INIConfig.load(filePath)
	local defaultFilePath = ac.getFolder(ac.FolderID.ACApps) .. "\\lua\\CHN-HUD\\user\\defaultTrackSections\\" .. ac.getTrackName() .. ".ini"
	if io.fileExists(defaultFilePath) then
		local defaultSectionsINI = ac.INIConfig.load(defaultFilePath)
		for i, section in defaultSectionsINI:iterate("SECTION", false) do
			local progress = defaultSectionsINI:get(section, "PROGRESS", 0)
			local position = defaultSectionsINI:get(section, "POSITION", 0)
			local text = defaultSectionsINI:get(section, "TEXT", "")
			userSectionsINI:set(section, "TEXT", text)
			userSectionsINI:set(section, "PROGRESS", progress)
			userSectionsINI:set(section, "POSITION", position)
			table.insert(trackSections, sectionData(i, text, progress, position))
		end
	else
		local sectionsINI = ac.INIConfig.trackData("sections.ini")
		if sectionsINI ~= nil then
			for i, section in sectionsINI:iterate("SECTION", false) do
				local start = sectionsINI:get(section, "IN", 0)
				local final = sectionsINI:get(section, "OUT", 0)
				local text = sectionsINI:get(section, "TEXT", "")
				local position = trackMapSettings.isClockwise and 2 or 3
				local center = tonumber(((final - start) / 2) + start)
				userSectionsINI:set(section, "TEXT", text)
				userSectionsINI:set(section, "PROGRESS", center)
				userSectionsINI:set(section, "POSITION", position)
				table.insert(trackSections, sectionData(i, text, center, position))
			end
		end
	end
	userSectionsINI:save()
	return trackSections
end

function sectionsMapSettings.loadSectionsINI()
	local trackSections = {}
	local filePath = ac.getFolder(ac.FolderID.ACApps) .. "\\lua\\CHN-HUD\\user\\trackSections\\" .. ac.getTrackName() .. ".ini"
	if not io.fileExists(filePath) then
		trackSections = sectionsMapSettings.resetSectionsINI()
	else
		local userSectionsINI = ac.INIConfig.load(filePath)
		if userSectionsINI ~= nil then
			for i, section in userSectionsINI:iterate("SECTION", false) do
				local progress = userSectionsINI:get(section, "PROGRESS", 0)
				local position = userSectionsINI:get(section, "POSITION", 0)
				local text = userSectionsINI:get(section, "TEXT", "")
				table.insert(trackSections, sectionData(i, text, progress, position))
			end
		end
	end
	return trackSections
end

function sectionsMapSettings.mainWindow()
	local types = { language.get("NUMBERS"), language.get("NAMES") }
	local initPos = 90
	if toggleButton.main("sectionsTrackActive", vec2(20, initPos), sectionsMapSettings.store.sectionsTrackActive, language.get("SHOW_SECTIONS")) then
		sectionsMapSettings.store.sectionsTrackActive = not sectionsMapSettings.store.sectionsTrackActive
	end

	initPos = initPos + 30
	if sectionsMapSettings.store.sectionsTrackActive then
		ui.dwriteDrawText(language.get("COLOR"), 12, vec2(250, initPos - 10), COLOR.WHITE)
		sectionsMapSettings.store.sectionsType = droplist.main(
			"sectionsType",
			language.get("TYPE"),
			vec2(20, initPos),
			utils.findLenghtLongestString(types, 12).x + 40,
			sectionsMapSettings.store.sectionsType,
			types,
			droplist.PosText.Start
		)
		sectionsMapSettings.store.sectionsBgColor =
			colorSelector.main(language.get("BG_COLOR_SECTIONS"), sectionsMapSettings.store.sectionsBgColor, vec2(250, initPos + 10), "bgcolor")

		ui.drawLine(vec2(220, initPos - 8), vec2(220, initPos + 65), COLOR.WHITE_LINE, 2)
		initPos = initPos + 35
		sectionsMapSettings.store.sectionsLenght = math.floor(
			slider.main(
				language.get("LENGHT"),
				string.format("%.0f", sectionsMapSettings.store.sectionsLenght),
				vec2(20, initPos + 5),
				100,
				sectionsMapSettings.store.sectionsLenght,
				5,
				10,
				slider.PosText.Start
			)
		)
		sectionsMapSettings.store.sectionsTextColor =
			colorSelector.main(language.get("TEXT_COLOR_SECTIONS"), sectionsMapSettings.store.sectionsTextColor, vec2(250, initPos + 5), "textcolor")

		initPos = initPos + 40
		local filePath = ac.getFolder(ac.FolderID.ACApps) .. "\\lua\\CHN-HUD\\user\\trackSections\\" .. ac.getTrackName() .. ".ini"
		sectionsMapSettings.store.trackSectionsEdited, sectionsMapSettings.store.resetSectionsINI = sectionPanel.main(
			"sectionsPanel",
			ac.INIConfig.load(filePath),
			vec2(20, initPos),
			vec2(ui.windowSize().x - 40, math.max(300, ui.windowSize().y - 270))
		)
		initPos = initPos + 310
	end

	if button.main(vec2(20, math.max(initPos, ui.windowSize().y - 70)), language.get("RESET_DEFAULT")) then
		resetToDefault()
	end
end

return sectionsMapSettings
