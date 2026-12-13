local generalPedalsSettings = require("src.settings.tabs.pedals.gereral.gereralPedalsSettings")

local pedalsData = require("src.data.pedals.pedalsData")

local rpm = {}

---@param data pedalsData
function rpm.drawRpm(data)
	local rpmRange = generalPedalsSettings.store.rpmMax - generalPedalsSettings.store.rpmMin

	if generalPedalsSettings.store.rpmType == 1 then
		local area = 0
		local spaceCircles
		local space
		local center
		local posY
		if generalPedalsSettings.store.rpmPos == 5 then
			space = data.currentWindowWidth * 0.95 - data.contentPositions[1][2].x - data.contentPositions[1][1].x - data.contentPositions[2][2].x
			if space < 75 * generalPedalsSettings.store.pedalsScale then
				data.currentWindowWidth = data.currentWindowWidth + (75 * generalPedalsSettings.store.pedalsScale - space)
				space = data.currentWindowWidth * 0.95 - data.contentPositions[1][2].x - data.contentPositions[1][1].x - data.contentPositions[2][2].x
			end

			if space == data.currentWindowWidth * 0.95 then
				center = data.currentWindowWidth / 2
			else
				center = data.contentPositions[1][1].x
					+ data.contentPositions[1][2].x
					+ (data.currentWindowWidth - data.contentPositions[1][1].x - data.contentPositions[1][2].x - data.contentPositions[2][2].x) / 2
			end
			posY = data.contentPositions[generalPedalsSettings.store.rpmPos][1].y + 10 * generalPedalsSettings.store.pedalsScale
		else
			space = data.currentWindowWidth * 0.95 - data.contentPositions[3][2].x - data.contentPositions[3][1].x - data.contentPositions[4][2].x
			if space < 75 * generalPedalsSettings.store.pedalsScale then
				data.currentWindowWidth = data.currentWindowWidth + (75 * generalPedalsSettings.store.pedalsScale - space)
				space = data.currentWindowWidth * 0.95 - data.contentPositions[3][2].x - data.contentPositions[3][1].x - data.contentPositions[4][2].x
			end
			if space == data.currentWindowWidth * 0.95 then
				center = data.currentWindowWidth / 2
			else
				center = data.contentPositions[3][2].x
					+ data.contentPositions[3][1].x
					+ (data.currentWindowWidth - data.contentPositions[3][1].x - data.contentPositions[3][2].x - data.contentPositions[4][2].x) / 2
			end
			posY = data.contentPositions[generalPedalsSettings.store.rpmPos][1].y - 10 * generalPedalsSettings.store.pedalsScale
		end

		area = space / data.currentWindowWidth
		spaceCircles = math.min((data.currentWindowWidth * area) / (generalPedalsSettings.store.numLights * generalPedalsSettings.store.pedalsScale), 18)
		pedalsData.setPositionContentCenter(data, generalPedalsSettings.store.rpmPos, vec2(space, 20 * generalPedalsSettings.store.pedalsScale))

		local initPos = center - (((generalPedalsSettings.store.numLights - 1) * spaceCircles) / 2) * generalPedalsSettings.store.pedalsScale
		local level = 0
		if CAR.rpm >= generalPedalsSettings.store.rpmMin then
			level = ((generalPedalsSettings.store.numLights * (CAR.rpm - generalPedalsSettings.store.rpmMin)) / rpmRange) + 1
		end
		local color = COLOR.GREEN
		if generalPedalsSettings.store.rpmProcessType == 1 then
			for i = 1, generalPedalsSettings.store.numLights, 1 do
				if CAR.rpm >= generalPedalsSettings.store.rpmMax * 0.98 then
					level = generalPedalsSettings.store.numLights
					if (8 * TIMER) % 2 >= 1 then
						color = COLOR.GRAY_BG
					else
						color = COLOR.RED
					end
				elseif i > level then
					color = COLOR.GRAY_BG
				elseif i >= generalPedalsSettings.store.numLights * 0.78 then
					color = COLOR.RED_DARK
				elseif i >= generalPedalsSettings.store.numLights * 0.45 then
					color = COLOR.YELLOW
				end
				ui.drawCircleFilled(vec2(initPos, posY), (spaceCircles * 0.45) * generalPedalsSettings.store.pedalsScale, color, 20 * generalPedalsSettings.store.pedalsScale)
				initPos = initPos + spaceCircles * generalPedalsSettings.store.pedalsScale
			end
		elseif generalPedalsSettings.store.rpmProcessType == 2 then
			if CAR.rpm >= CAR.rpmLimiter * 0.96 then
				level = generalPedalsSettings.store.numLights
				if (8 * TIMER) % 2 >= 1 then
					color = COLOR.GRAY_BG
				else
					color = COLOR.RED_DARK
				end
			elseif CAR.rpm >= CAR.rpmLimiter * 0.95 then
				color = COLOR.RED_DARK
			elseif CAR.rpm >= CAR.rpmLimiter * 0.90 then
				color = COLOR.YELLOW
			end

			for i = 1, generalPedalsSettings.store.numLights, 1 do
				if i > level then
					color = COLOR.GRAY_BG
				end
				ui.drawCircleFilled(vec2(initPos, posY), (spaceCircles * 0.45) * generalPedalsSettings.store.pedalsScale, color, 20 * generalPedalsSettings.store.pedalsScale)
				initPos = initPos + spaceCircles * generalPedalsSettings.store.pedalsScale
			end
		end
	elseif generalPedalsSettings.store.rpmType == 2 then
		local width
		local space
		local initPosX
		local center
		local initPosY
		if generalPedalsSettings.store.rpmPos == 5 then
			space = data.currentWindowWidth - data.contentPositions[1][2].x - data.contentPositions[1][1].x - data.contentPositions[2][2].x
			width = space * generalPedalsSettings.store.barLength
			if space < 75 * generalPedalsSettings.store.pedalsScale then
				data.currentWindowWidth = data.currentWindowWidth + (75 * generalPedalsSettings.store.pedalsScale - space)
				space = data.currentWindowWidth - data.contentPositions[1][2].x - data.contentPositions[1][1].x - data.contentPositions[2][2].x
				width = space * generalPedalsSettings.store.barLength
			end

			center = data.contentPositions[1][1].x
				+ data.contentPositions[1][2].x
				+ (data.currentWindowWidth - data.contentPositions[1][2].x - data.contentPositions[1][1].x - data.contentPositions[2][2].x) / 2
			pedalsData.setPositionContentCenter(data, generalPedalsSettings.store.rpmPos, vec2(width, 20 * generalPedalsSettings.store.pedalsScale))
			initPosY = data.contentPositions[1][1].y + 4 * generalPedalsSettings.store.pedalsScale
		else
			space = data.currentWindowWidth - data.contentPositions[3][2].x - data.contentPositions[3][1].x - data.contentPositions[4][2].x
			width = space * generalPedalsSettings.store.barLength
			if space < 75 * generalPedalsSettings.store.pedalsScale then
				data.currentWindowWidth = data.currentWindowWidth + (75 * generalPedalsSettings.store.pedalsScale - space)
				space = data.currentWindowWidth - data.contentPositions[3][2].x - data.contentPositions[3][1].x - data.contentPositions[4][2].x
				width = space * generalPedalsSettings.store.barLength
			end

			center = data.contentPositions[3][1].x
				+ data.contentPositions[3][2].x
				+ (data.currentWindowWidth - data.contentPositions[3][2].x - data.contentPositions[3][1].x - data.contentPositions[4][2].x) / 2
			pedalsData.setPositionContentCenter(data, generalPedalsSettings.store.rpmPos, vec2(width, 20 * generalPedalsSettings.store.pedalsScale))
			initPosY = data.contentPositions[generalPedalsSettings.store.rpmPos][1].y + 2 * generalPedalsSettings.store.pedalsScale
		end
		local barHeight = 14 * generalPedalsSettings.store.pedalsScale
		initPosX = center - (width / 2)
		ui.drawRectFilled(vec2(initPosX, initPosY), vec2(initPosX + width, initPosY + barHeight), COLOR.GRAY_BG, 10 * generalPedalsSettings.store.pedalsScale)
		if CAR.rpm >= generalPedalsSettings.store.rpmMin then
			local length = initPosX + ((width * (CAR.rpm - generalPedalsSettings.store.rpmMin)) / rpmRange)
			local color = COLOR.GREEN

			if CAR.rpm >= generalPedalsSettings.store.rpmMax then
				length = initPosX + width
				if (8 * TIMER) % 2 >= 1 then
					color = COLOR.GRAY_BG
				else
					color = COLOR.RED_DARK
				end
			elseif CAR.rpm >= generalPedalsSettings.store.rpmMax * 0.95 then
				color = COLOR.RED_DARK
			elseif CAR.rpm >= generalPedalsSettings.store.rpmMax * 0.90 then
				color = COLOR.YELLOW
			end

			ui.drawRectFilled(vec2(initPosX, initPosY), vec2(length, initPosY + barHeight), color, 10 * generalPedalsSettings.store.pedalsScale)
		end
	end
end

return rpm
