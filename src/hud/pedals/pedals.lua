local generalPedalsSettings = require("src.settings.tabs.pedals.gereral.gereralPedalsSettings")
local pedalsConfiguration = require("src.settings.tabs.pedals.pedalsConfiguration.pedalsConfigurationSettings")
local telemetrySettings = require("src.settings.tabs.pedals.telemetry.telemetrySettings")
local window = require("common.window")
local pinCheckBox = require("src.ui.buttons.pinCheckBox")
local rect = require("src.ui.background.rect")
local pedalsData = require("src.data.pedals.pedalsData")

local gear = require("src.hud.pedals.components.gear")
local bars = require("src.hud.pedals.components.bars")
local rpm = require("src.hud.pedals.components.rpm")
local speed = require("src.hud.pedals.components.speed")
local wheel = require("src.hud.pedals.components.wheel")
local abs = require("src.hud.pedals.components.abs")
local tc = require("src.hud.pedals.components.tc")
local drs = require("src.hud.pedals.components.drs")
local brakeBias = require("src.hud.pedals.components.brakeBias")
local p2p = require("src.hud.pedals.components.p2p")
local fuel = require("src.hud.pedals.components.fuel")
local telemetry = require("src.hud.pedals.components.telemetry")

local pedals = {}

---@type pedalsData
local data = nil

function pedals.init()
	data = pedalsData.new()
end

function pedals.onSessionStart()
	data = pedalsData.new()
end

function pedals.windowMain()
	ui.pushDWriteFont("fonts/Montserrat-Bold.ttf")
	data.fontBar = 15 * generalPedalsSettings.store.pedalsScale
	data.fontBarInfinite = 25 * generalPedalsSettings.store.pedalsScale
	data.fontContentBottom = 13 * generalPedalsSettings.store.pedalsScale

	data.barSize = vec2(20, 60) * generalPedalsSettings.store.pedalsScale
	data.barSpace = 4 * generalPedalsSettings.store.pedalsScale
	data.barLimitSize = vec2(20, 6) * generalPedalsSettings.store.pedalsScale
	data.barMidleSize = vec2(20, 44) * generalPedalsSettings.store.pedalsScale
	data.barPaddingMidle = 2 * generalPedalsSettings.store.pedalsScale

	pedalsData.resetContentPositions(data, data.currentWindowSize)

	if
		pedalsConfiguration.store.textBarsActive
		and data.contentMidle > 0
		and (
			pedalsConfiguration.store.clutchActive
			or pedalsConfiguration.store.brakeActive
			or pedalsConfiguration.store.throttleActive
			or pedalsConfiguration.store.handbrakeActive
		)
	then
		data.contentTop = data.contentTop + 8 * generalPedalsSettings.store.pedalsScale
	end

	data.currentWindowWidth = 0
	data.currentWindowHeight = data.contentMidle + data.contentTop + data.contentBottom
	data.contentMidle = 0

	rect.drawRectRounded(vec2(0, 0), data.currentWindowSize, WINDOWS_COLOR, 10 * generalPedalsSettings.store.pedalsScale, 20)

	if telemetrySettings.store.telemetryActive and telemetrySettings.store.telemetryPos == 1 then
		telemetry.drawTelemetry(data)
		data.currentWindowWidth = telemetrySettings.store.telemetryLenght * generalPedalsSettings.store.pedalsScale
	end

	if generalPedalsSettings.store.gearActive then
		gear.drawGear(data)
	else
		data.fontGear = 0
	end

	if generalPedalsSettings.store.speedActive then
		speed.drawSpeed(data)
	end
	if generalPedalsSettings.store.gearActive or generalPedalsSettings.store.speedActive then
		data.currentWindowWidth = data.currentWindowWidth + 60 * generalPedalsSettings.store.pedalsScale
	end

	data.currentWindowWidth = data.currentWindowWidth + 7 * generalPedalsSettings.store.pedalsScale + data.barSpace

	if pedalsConfiguration.store.clutchActive then
		bars.drawClutch(data)
	end
	if pedalsConfiguration.store.brakeActive then
		bars.drawBrake(data)
	end
	if pedalsConfiguration.store.throttleActive then
		bars.drawAccelerator(data)
	end
	if pedalsConfiguration.store.handbrakeActive then
		bars.drawHandbrake(data)
	end
	if pedalsConfiguration.store.ffbActive then
		bars.drawFFB(data)
	end

	data.currentWindowWidth = data.currentWindowWidth + 7 * generalPedalsSettings.store.pedalsScale

	if generalPedalsSettings.store.wheelActive then
		wheel.drawWheel(data)
	end
	if generalPedalsSettings.store.absActive and CAR.absModes ~= 0 then
		abs.drawABS(data)
	end
	if generalPedalsSettings.store.brakeBiasActive then
		brakeBias.drawBrakeBias(data)
	end
	if generalPedalsSettings.store.fuelActive then
		fuel.drawFuel(data)
	end
	if generalPedalsSettings.store.tractionControlActive and CAR.tractionControlModes ~= 0 then
		tc.drawTC(data)
	end
	if generalPedalsSettings.store.drsActvationActive and CAR.drsPresent then
		drs.drawDRSActivation(data)
	end
	if generalPedalsSettings.store.p2pActive and CAR.kersPresent then
		p2p.drawP2p(data)
	end
	if generalPedalsSettings.store.rpmActive then
		rpm.drawRpm(data)
	end

	if telemetrySettings.store.telemetryActive and telemetrySettings.store.telemetryPos == 2 then
		telemetry.drawTelemetry(data)
		data.currentWindowWidth = data.currentWindowWidth + telemetrySettings.store.telemetryLenght * generalPedalsSettings.store.pedalsScale
	end

	if data.contentPositions[1][2] ~= vec2(0, 0) or data.contentPositions[2][2] ~= vec2(0, 0) or data.contentPositions[5][2] ~= vec2(0, 0) then
		data.contentTop = math.max(data.contentPositions[1][2].y, data.contentPositions[2][2].y, data.contentPositions[5][2].y)
	else
		data.contentTop = 0
	end

	if data.contentPositions[3][2] ~= vec2(0, 0) or data.contentPositions[4][2] ~= vec2(0, 0) or data.contentPositions[6][2] ~= vec2(0, 0) then
		data.contentBottom = math.max(data.contentPositions[3][2].y, data.contentPositions[4][2].y, data.contentPositions[6][2].y)
	else
		data.contentBottom = 0
	end

	local windowWidth = data.currentWindowWidth
	local telemetryWidth = 0
	if telemetrySettings.store.telemetryActive then
		windowWidth = data.currentWindowWidth - telemetrySettings.store.telemetryLenght * generalPedalsSettings.store.pedalsScale
		telemetryWidth = telemetrySettings.store.telemetryLenght * generalPedalsSettings.store.pedalsScale
	end
	if
		windowWidth < (data.contentPositions[1][2].x + data.contentPositions[2][2].x + data.contentPositions[5][2].x)
		or windowWidth < (data.contentPositions[3][2].x + data.contentPositions[4][2].x + data.contentPositions[6][2].x)
	then
		data.currentWindowWidth = math.max(
			data.contentPositions[1][2].x + data.contentPositions[2][2].x + data.contentPositions[5][2].x,
			data.contentPositions[3][2].x + data.contentPositions[4][2].x + data.contentPositions[6][2].x
		) + telemetryWidth
	end

	data.currentWindowSize = vec2(data.currentWindowWidth, data.currentWindowHeight)
	window.resize(data.currentWindowSize, WINDOW_NAMES.pedals)
	pinCheckBox.main(WINDOW_NAMES.pedals, window.getWindow(WINDOW_NAMES.pedals):pinned(), data.currentWindowSize)
end

return pedals
