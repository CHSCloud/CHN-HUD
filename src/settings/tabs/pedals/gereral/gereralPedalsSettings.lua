local language = require("language.language")
local utils = require("common.utils")
local slider = require("src.ui.selectors.slider")
local button = require("src.ui.buttons.button")
local droplist = require("src.ui.selectors.droplist")
local droplistWithRemove = require("src.ui.selectors.droplistWithRemove")
local toggleButton = require("src.ui.buttons.toggleButton")

local generalPedalsSettings = {}

local defaultValues = {
	pedalsScale = 1,
	gearActive = true,
	speedActive = true,
	wheelActive = true,
	absActive = true,

	brakeBiasActive = true,
	brakebiasPos = 3,

	p2pActive = false,
	p2pLenght = 0.65,
	p2pPos = 6,

	tractionControlActive = false,
	tractionControlPos = 2,

	fuelActive = true,
	fuelOption = 1,
	fuelPos = 4,

	rpmActive = true,
	wheelType = 1,

	rpmPos = 5,
	rpmType = 1,
	rpmProcessType = 1,
	numLights = 9,
	barLength = 0.55,
	manualRpmActive = false,
	rpmMin = CAR.rpmLimiter * 0.80,
	rpmMax = CAR.rpmLimiter * 0.98,

	drsActvationActive = false,
	drsPos = 1,
}

generalPedalsSettings.store = ac.storage(defaultValues)

local wheelsLabels = {
	language.get("SIMPLE"),
}

generalPedalsSettings.wheels = {
	"",
}

local positionsKeysBorders = {}
local positionsKeysCenter = {}
local positionsBorders = {}
local positionsCenters = {}
local fuelOptions = {}

local function findWheels()
	local dir = ac.getFolder(ac.FolderID.ACAppsLua) .. "\\CHN-HUD\\assets\\pedals\\wheels"
	table.clear(generalPedalsSettings.wheels)
	table.clear(wheelsLabels)
	table.insert(generalPedalsSettings.wheels, "")
	table.insert(wheelsLabels, language.get("SIMPLE"))
	io.scanDir(dir, function(fileName)
		table.insert(generalPedalsSettings.wheels, fileName)
		table.insert(wheelsLabels, string.sub(fileName:gsub("%.%w+$", ""), 1, 25))
	end)
end

function generalPedalsSettings.init()
	findWheels()
end

local function resetToDefault()
	for key, value in pairs(defaultValues) do
		generalPedalsSettings.store[key] = value
	end
end

local function invertPositionBorder(oldPos, newPos, keyPos)
	for key, value in pairs(positionsKeysBorders) do
		if key ~= keyPos then
			if value == newPos then
				generalPedalsSettings.store[key] = oldPos
				positionsKeysBorders[key] = oldPos
			end
		end
	end
end

local function invertPositionCenter(oldPos, newPos, keyPos)
	for key, value in pairs(positionsKeysCenter) do
		if key ~= keyPos then
			if value == newPos then
				generalPedalsSettings.store[key] = oldPos
				positionsKeysCenter[key] = oldPos
			end
		end
	end
end

local function selectNewWheel()
	os.openFileDialog({
		title = language.get("SELECT_WHEEL"),
		defaultFolder = ac.getFolder(ac.FolderID.Root),
		fileTypes = {
			{
				name = language.get("IMAGES") .. " (.png, .jpg, .jpeg, .webp)",
				mask = "*.png;*.jpg;*.jpeg;*.webp",
			},
		},
		addAllFilesFileType = true,
		flags = bit.bor(os.DialogFlags.PathMustExist, os.DialogFlags.FileMustExist),
	}, function(err, filename)
		if err or not filename or filename == "" then
			return
		end

		local sourceFile = io.open(filename, "rb")

		if not sourceFile then
			return
		end

		local content = sourceFile:read("*a")
		sourceFile:close()

		local name = filename:match("([^\\/]+)$")
		local newWheel = io.open(ac.getFolder(ac.FolderID.ACAppsLua) .. "\\CHN-HUD\\assets\\pedals\\wheels\\" .. name, "wb")
		if newWheel then
			newWheel:write(content)
			newWheel:close()
			findWheels()
			generalPedalsSettings.store.wheelType = table.indexOf(wheelsLabels, string.sub(name:gsub("%.%w+$", ""), 1, 25)) or 1
		end
	end)
end

---@param wheelType number
local function removeWheel(wheelType)
	local fileName = generalPedalsSettings.wheels[wheelType]
	io.deleteFile(ac.getFolder(ac.FolderID.ACAppsLua) .. "\\CHN-HUD\\assets\\pedals\\wheels\\" .. fileName)
	table.remove(generalPedalsSettings.wheels, wheelType)
	table.remove(wheelsLabels, wheelType)
	generalPedalsSettings.store.wheelType = 1
end

-- Desenha a seção de outros
--- @param pos vec2
local function drawOthers(pos)
	ui.dwriteDrawText(language.get("OTHERS"), 12, vec2(pos.x - 5, pos.y), COLOR.WHITE)

	pos.y = pos.y + 25
	if toggleButton.main("fuel", pos, generalPedalsSettings.store.fuelActive, language.get("FUEL")) then
		generalPedalsSettings.store.fuelActive = not generalPedalsSettings.store.fuelActive
	end
	if generalPedalsSettings.store.fuelActive then
		local old = generalPedalsSettings.store.fuelPos
		generalPedalsSettings.store.fuelPos = droplist.main(
			"##fuelPos",
			"|  " .. language.get("POSITION"),
			vec2(pos.x + ui.measureDWriteText(language.get("FUEL"), 12).x + 60, pos.y - 4),
			utils.findLenghtLongestString(positionsBorders, 12).x + 40,
			generalPedalsSettings.store.fuelPos,
			positionsBorders,
			droplist.PosText.Start
		)
		if generalPedalsSettings.store.fuelPos ~= old then
			invertPositionBorder(old, generalPedalsSettings.store.fuelPos, "fuelPos")
		end

		generalPedalsSettings.store.fuelOption = droplist.main(
			"##fuelOption",
			"",
			vec2(pos.x + ui.measureDWriteText(language.get("FUEL"), 12).x + 260, pos.y - 4),
			utils.findLenghtLongestString(positionsBorders, 12).x + 40,
			generalPedalsSettings.store.fuelOption,
			fuelOptions,
			droplist.PosText.Start
		)
	end
	pos.y = pos.y + 30
	if toggleButton.main("brakeBias", pos, generalPedalsSettings.store.brakeBiasActive, language.get("BRAKE_BIAS")) then
		generalPedalsSettings.store.brakeBiasActive = not generalPedalsSettings.store.brakeBiasActive
	end
	if generalPedalsSettings.store.brakeBiasActive then
		local old = generalPedalsSettings.store.brakebiasPos
		generalPedalsSettings.store.brakebiasPos = droplist.main(
			"##brakebiasPos",
			"|  " .. language.get("POSITION"),
			vec2(pos.x + ui.measureDWriteText(language.get("BRAKE_BIAS"), 12).x + 60, pos.y - 3),
			utils.findLenghtLongestString(positionsBorders, 12).x + 40,
			generalPedalsSettings.store.brakebiasPos,
			positionsBorders,
			droplist.PosText.Start
		)
		if generalPedalsSettings.store.brakebiasPos ~= old then
			invertPositionBorder(old, generalPedalsSettings.store.brakebiasPos, "brakebiasPos")
		end
	end

	pos.y = pos.y + 30
	if toggleButton.main("tc", pos, generalPedalsSettings.store.tractionControlActive, language.get("TC")) then
		generalPedalsSettings.store.tractionControlActive = not generalPedalsSettings.store.tractionControlActive
	end

	if CAR.tractionControlModes == 0 then
		ui.setCursor(vec2(pos.x + ui.measureDWriteText(language.get("TC"), 12).x + 55, pos.y))
		ui.dwriteTextAligned(language.get("ALERT_TC"), 12, ui.Alignment.Center, ui.Alignment.Center, vec2(250, 20), false, COLOR.RED)
	else
		if generalPedalsSettings.store.tractionControlActive then
			local old = generalPedalsSettings.store.tractionControlPos
			generalPedalsSettings.store.tractionControlPos = droplist.main(
				"##tractionControlPos",
				"|  " .. language.get("POSITION"),
				vec2(pos.x + ui.measureText(language.get("TC")).x + 85, pos.y - 3),
				utils.findLenghtLongestString(positionsBorders, 12).x + 40,
				generalPedalsSettings.store.tractionControlPos,
				positionsBorders,
				droplist.PosText.Start
			)
			if generalPedalsSettings.store.tractionControlPos ~= old then
				invertPositionBorder(old, generalPedalsSettings.store.tractionControlPos, "tractionControlPos")
			end
		end
	end

	pos.y = pos.y + 30
	if toggleButton.main("drs", pos, generalPedalsSettings.store.drsActvationActive, "DRS") then
		generalPedalsSettings.store.drsActvationActive = not generalPedalsSettings.store.drsActvationActive
	end

	if not CAR.drsPresent then
		ui.setCursor(vec2(pos.x + ui.measureDWriteText("DRS", 12).x + 18, pos.y))
		ui.dwriteTextAligned(language.get("ALERT_DRS"), 12, ui.Alignment.Center, ui.Alignment.Center, vec2(250, 20), false, COLOR.RED)
	else
		if generalPedalsSettings.store.drsActvationActive then
			local old = generalPedalsSettings.store.drsPos
			generalPedalsSettings.store.drsPos = droplist.main(
				"##drsPos",
				"|  " .. language.get("POSITION"),
				vec2(pos.x + ui.measureText("DRS").x + 85, pos.y - 3),
				utils.findLenghtLongestString(positionsBorders, 12).x + 40,
				generalPedalsSettings.store.drsPos,
				positionsBorders,
				droplist.PosText.Start
			)
			if generalPedalsSettings.store.drsPos ~= old then
				invertPositionBorder(old, generalPedalsSettings.store.drsPos, "drsPos")
			end
		end
	end

	return pos
end

-- Desenha a seção de RPM
local function drawRPM(pos)
	local copyPos = pos + vec2(300, 0)
	--pedalsSettings.store.rpmPos = 5
	local rpmLabels = {
		language.get("SHIFT_LIGHTS"),
		language.get("BAR"),
	}
	local processCircleType = {
		language.get("DEFAULT"),
		language.get("TOTAL"),
	}

	ui.dwriteDrawText("RPM", 12, vec2(pos.x - 5, pos.y), COLOR.WHITE)

	pos.y = pos.y + 25
	if toggleButton.main("rpm", vec2(pos.x, pos.y), generalPedalsSettings.store.rpmActive, "") then
		generalPedalsSettings.store.rpmActive = not generalPedalsSettings.store.rpmActive
	end

	if generalPedalsSettings.store.rpmActive then
		local exampleRPpedalsSettingsX = pos.x + 70
		local exampleRPpedalsSettingsY = pos.y + 20
		pos.y = pos.y + 30

		local old = generalPedalsSettings.store.rpmPos
		generalPedalsSettings.store.rpmPos = droplist.main(
			"##rpmPos",
			language.get("POSITION"),
			vec2(pos.x, pos.y),
			utils.findLenghtLongestString(positionsCenters, 12).x + 160,
			generalPedalsSettings.store.rpmPos,
			positionsCenters,
			droplist.PosText.Start
		)
		if generalPedalsSettings.store.rpmPos ~= old then
			invertPositionCenter(old, generalPedalsSettings.store.rpmPos, "rpmPos")
		end

		pos.y = pos.y + 30

		generalPedalsSettings.store.rpmType = droplist.main(
			"##rpmType",
			language.get("TYPE"),
			vec2(pos.x, pos.y + 5),
			160,
			generalPedalsSettings.store.rpmType,
			rpmLabels,
			droplist.PosText.Start
		)

		if generalPedalsSettings.store.rpmType == 1 then
			pos.y = pos.y + 40
			generalPedalsSettings.store.rpmProcessType = droplist.main(
				"##progress",
				language.get("PROGRESS"),
				vec2(pos.x, pos.y),
				utils.findLenghtLongestString(processCircleType, 12).x + 40,
				generalPedalsSettings.store.rpmProcessType,
				processCircleType,
				droplist.PosText.Start
			)
			for i = 1, 9 do
				local c1, c2, c3 = COLOR.GREEN, COLOR.GREEN, COLOR.GREEN

				if generalPedalsSettings.store.rpmProcessType == 1 then
					if i > 7 then
						c1, c2, c3 = COLOR.GRAY_BG, COLOR.GRAY_BG, COLOR.RED_DARK
					elseif i > 4 then
						c1, c2, c3 = COLOR.GRAY_BG, COLOR.YELLOW, COLOR.YELLOW
					end
				else
					c2, c3 = COLOR.YELLOW, COLOR.RED_DARK
					if i > 7 then
						c1, c2 = COLOR.GRAY_BG, COLOR.GRAY_BG
					elseif i > 4 then
						c1 = COLOR.GRAY_BG
					end
				end

				ui.drawCircleFilled(vec2(exampleRPpedalsSettingsX, exampleRPpedalsSettingsY - 30), 5, c1, 20)
				ui.drawCircleFilled(vec2(exampleRPpedalsSettingsX, exampleRPpedalsSettingsY - 15), 5, c2, 20)
				ui.drawCircleFilled(vec2(exampleRPpedalsSettingsX, exampleRPpedalsSettingsY), 5, c3, 20)
				exampleRPpedalsSettingsX = exampleRPpedalsSettingsX + 11
			end

			pos.y = pos.y + 30
			generalPedalsSettings.store.numLights = math.floor(
				slider.main(
					language.get("NUM_LIGHTS"),
					string.format("%i", generalPedalsSettings.store.numLights),
					vec2(pos.x, pos.y + 10),
					135,
					generalPedalsSettings.store.numLights,
					6,
					25,
					slider.PosText.Start
				)
			)
		elseif generalPedalsSettings.store.rpmType == 2 then
			pos.y = pos.y + 35

			ui.drawRectFilled(
				vec2(exampleRPpedalsSettingsX - 5, exampleRPpedalsSettingsY - 35),
				vec2(exampleRPpedalsSettingsX + 93, exampleRPpedalsSettingsY - 25),
				COLOR.GRAY_BG,
				10
			)
			ui.drawRectFilled(
				vec2(exampleRPpedalsSettingsX - 5, exampleRPpedalsSettingsY - 35),
				vec2(exampleRPpedalsSettingsX - 5 + (98 * 0.45), exampleRPpedalsSettingsY - 25),
				COLOR.GREEN,
				10
			)
			ui.drawRectFilled(
				vec2(exampleRPpedalsSettingsX - 5, exampleRPpedalsSettingsY - 20),
				vec2(exampleRPpedalsSettingsX + 93, exampleRPpedalsSettingsY - 10),
				COLOR.GRAY_BG,
				10
			)
			ui.drawRectFilled(
				vec2(exampleRPpedalsSettingsX - 5, exampleRPpedalsSettingsY - 20),
				vec2(exampleRPpedalsSettingsX - 5 + (98 * 0.75), exampleRPpedalsSettingsY - 10),
				COLOR.YELLOW,
				10
			)
			ui.drawRectFilled(
				vec2(exampleRPpedalsSettingsX - 5, exampleRPpedalsSettingsY - 5),
				vec2(exampleRPpedalsSettingsX + 93, exampleRPpedalsSettingsY + 5),
				COLOR.GRAY_BG,
				10
			)
			ui.drawRectFilled(
				vec2(exampleRPpedalsSettingsX - 5, exampleRPpedalsSettingsY - 5),
				vec2(exampleRPpedalsSettingsX - 5 + 98, exampleRPpedalsSettingsY + 5),
				COLOR.RED,
				10
			)

			generalPedalsSettings.store.barLength = slider.main(
				language.get("PERCENTAGE"),
				string.format("%.0f", (generalPedalsSettings.store.barLength + 0.05) * 100) .. "%",
				vec2(pos.x, pos.y + 10),
				130,
				generalPedalsSettings.store.barLength,
				0.25,
				0.95,
				slider.PosText.Start
			)
		end

		pos.y = pos.y + 40
		if toggleButton.main("rpmManual", vec2(pos.x, pos.y), generalPedalsSettings.store.manualRpmActive, language.get("MANUAL_RPM")) then
			generalPedalsSettings.store.manualRpmActive = not generalPedalsSettings.store.manualRpmActive
		end
		if generalPedalsSettings.store.manualRpmActive then
			pos.y = pos.y + 20
			generalPedalsSettings.store.rpmMin = slider.main(
				language.get("MIN"),
				string.format("%.0f", generalPedalsSettings.store.rpmMin) .. " rpm",
				vec2(pos.x, pos.y + 10),
				150,
				generalPedalsSettings.store.rpmMin,
				CAR.rpmMinimum,
				CAR.rpmLimiter,
				slider.PosText.Start
			)

			pos.y = pos.y + 30
			generalPedalsSettings.store.rpmMax = slider.main(
				language.get("MAX"),
				string.format("%.0f", generalPedalsSettings.store.rpmMax) .. " rpm",
				vec2(pos.x, pos.y + 10),
				150,
				generalPedalsSettings.store.rpmMax,
				CAR.rpmMinimum,
				CAR.rpmLimiter,
				slider.PosText.Start
			)
		else
			generalPedalsSettings.store.rpmMin = CAR.rpmLimiter * 0.80
			generalPedalsSettings.store.rpmMax = CAR.rpmLimiter * 0.98
		end

		--
	end

	ui.dwriteDrawText("P2P", 12, vec2(copyPos.x - 5, copyPos.y), COLOR.WHITE)
	copyPos.y = copyPos.y + 25
	if toggleButton.main("battery", vec2(copyPos.x, copyPos.y), generalPedalsSettings.store.p2pActive, "") then
		generalPedalsSettings.store.p2pActive = not generalPedalsSettings.store.p2pActive
	end
	if CAR.kersPresent then
		if generalPedalsSettings.store.p2pActive then
			local old = generalPedalsSettings.store.p2pPos
			copyPos.y = copyPos.y + 30
			generalPedalsSettings.store.p2pPos = droplist.main(
				"##p2pPos",
				language.get("POSITION"),
				vec2(copyPos.x, copyPos.y - 3),
				utils.findLenghtLongestString(positionsCenters, 12).x + 160,
				generalPedalsSettings.store.p2pPos,
				positionsCenters,
				droplist.PosText.Start
			)
			if generalPedalsSettings.store.p2pPos ~= old then
				invertPositionCenter(old, generalPedalsSettings.store.p2pPos, "p2pPos")
			end

			copyPos.y = copyPos.y + 30
			generalPedalsSettings.store.p2pLenght = slider.main(
				language.get("LENGHT"),
				string.format("%.0f", (generalPedalsSettings.store.p2pLenght + 0.05) * 100) .. "%",
				vec2(copyPos.x, copyPos.y + 10),
				130,
				generalPedalsSettings.store.p2pLenght,
				0.25,
				0.95,
				slider.PosText.Start
			)
		end
	else
		ui.setCursor(vec2(copyPos.x + ui.measureDWriteText("P2P", 12).x + 30, copyPos.y))
		ui.dwriteTextAligned(language.get("ALERT_P2P"), 12, ui.Alignment.Center, ui.Alignment.Center, vec2(180, 20), false, COLOR.RED)
	end
end

function generalPedalsSettings.mainWindow()
	positionsBorders = {
		language.get("TOP_LEFT"),
		language.get("TOP_RIGHT"),
		language.get("BOTTOM_LEFT"),
		language.get("BOTTOM_RIGHT"),
	}
	positionsCenters = {
		[5] = language.get("TOP_CENTER"),
		[6] = language.get("BOTTOM_CENTER"),
	}

	positionsKeysBorders = {
		brakebiasPos = generalPedalsSettings.store.brakebiasPos,
		fuelPos = generalPedalsSettings.store.fuelPos,
		tractionControlPos = generalPedalsSettings.store.tractionControlPos,
		drsPos = generalPedalsSettings.store.drsPos,
	}
	positionsKeysCenter = {
		rpmPos = generalPedalsSettings.store.rpmPos,
		p2pPos = generalPedalsSettings.store.p2pPos,
	}

	fuelOptions = {
		"Default",
		"Fuel per Lap",
		"Est. Laps",
	}
	-- Layout
	local initPos = 90

	initPos = initPos + 20
	generalPedalsSettings.store.pedalsScale = slider.main(
		language.get("SIZE"),
		string.format("%.2f", generalPedalsSettings.store.pedalsScale),
		vec2(20, initPos),
		250,
		generalPedalsSettings.store.pedalsScale,
		0.5,
		3
	)

	initPos = initPos + 35
	ui.drawLine(vec2(10, initPos), vec2(WindowSettingsSize.x - 18, initPos), COLOR.WHITE_LINE, 2)

	-- DIREÇÃO
	initPos = initPos + 10

	ui.dwriteDrawText(language.get("STEERING"), 12, vec2(15, initPos), COLOR.WHITE)

	initPos = initPos + 25
	if toggleButton.main("gear", vec2(20, initPos), generalPedalsSettings.store.gearActive, language.get("GEAR")) then
		generalPedalsSettings.store.gearActive = not generalPedalsSettings.store.gearActive
	end

	initPos = initPos + 25
	if toggleButton.main("speed", vec2(20, initPos), generalPedalsSettings.store.speedActive, language.get("SPEED")) then
		generalPedalsSettings.store.speedActive = not generalPedalsSettings.store.speedActive
	end

	initPos = initPos + 25
	if toggleButton.main("abs", vec2(20, initPos), generalPedalsSettings.store.absActive, language.get("ABS")) then
		generalPedalsSettings.store.absActive = not generalPedalsSettings.store.absActive
	end
	-- Alerta do ABS
	if CAR.absModes == 0 then
		ui.setCursor(vec2(20 + ui.measureDWriteText("ABS", 12).x + 53, initPos))
		ui.dwriteTextAligned(language.get("ALERT_ABS"), 12, ui.Alignment.Center, ui.Alignment.Center, vec2(180, 20), false, COLOR.RED)
	end

	initPos = initPos + 25
	if toggleButton.main("wheel", vec2(20, initPos), generalPedalsSettings.store.wheelActive, language.get("WHEEL")) then
		generalPedalsSettings.store.wheelActive = not generalPedalsSettings.store.wheelActive
	end
	if generalPedalsSettings.store.wheelActive then
		local isRemoved
		generalPedalsSettings.store.wheelType, isRemoved = droplistWithRemove.main(
			"##wheelType",
			"",
			vec2(110, initPos - 3),
			utils.findLenghtLongestString(wheelsLabels, 12).x + 50,
			generalPedalsSettings.store.wheelType,
			wheelsLabels,
			droplistWithRemove.PosText.Start,
			{ language.get("SIMPLE"), "Iracing" }
		)

		if isRemoved then
			removeWheel(generalPedalsSettings.store.wheelType)
		end

		if button.main(vec2(20, initPos + 35), language.get("UPLOAD_WHEEL")) then
			selectNewWheel()
		end
	end

	initPos = initPos + 75
	ui.drawLine(vec2(10, initPos), vec2(WindowSettingsSize.x - 18, initPos), COLOR.WHITE_LINE, 2)

	-- OUTROS
	drawOthers(vec2(420, 155))

	-- RPM
	drawRPM(vec2(20, 340))

	-- Botão Reset
	initPos = initPos + 240
	if button.main(vec2(20, initPos), language.get("RESET_DEFAULT")) then
		resetToDefault()
	end
end

-- Executando funções de inicialização
ac.onFolderChanged(ac.getFolder(ac.FolderID.ACAppsLua) .. "\\CHN-HUD\\assets\\pedals\\wheels\\", nil, true, function(files)
	findWheels()
	if generalPedalsSettings.store.wheelType > #wheelsLabels then
		generalPedalsSettings.store.wheelType = 1
	end
end)

return generalPedalsSettings
