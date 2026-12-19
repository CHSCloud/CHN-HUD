local generalLeaderboardSettings = require("src.settings.tabs.leaderboard.general.generalLeaderboardSettings")
local contentLeaderboardSettings = require("src.settings.tabs.leaderboard.content.contentLeaderboardSettings")
local position = {}

-- Desenha posições
---@param data leaderboardData
---@param logoPath string
---@param nationPath string
---@param driverDrawNumber number
---@param carPosition number
---@param driverName string
---@param pos vec2
---@param color rgbm
function position.drawPosition(data, logoPath, nationPath, driverDrawNumber, carPosition, driverName, pos, color)
	local backgroundColor
	if driverDrawNumber % 2 == 1 then
		backgroundColor = WINDOWS_COLOR
	else
		backgroundColor = COLOR.GRAY_BG
	end
	ui.drawRectFilled(pos, pos + vec2(data.currentWindowSize.x, 35 * generalLeaderboardSettings.store.leaderboardScale), backgroundColor)

	-- Desenha posição do jogador
	ui.drawRectFilled(
		pos + vec2(10, 2.5):scale(generalLeaderboardSettings.store.leaderboardScale),
		pos + vec2(40, 32.5):scale(generalLeaderboardSettings.store.leaderboardScale),
		color,
		5 * generalLeaderboardSettings.store.leaderboardScale
	)
	ui.setCursor(pos + vec2(10, 2.5):scale(generalLeaderboardSettings.store.leaderboardScale))
	ui.dwriteTextAligned(
		tostring(carPosition),
		20 * generalLeaderboardSettings.store.leaderboardScale,
		ui.Alignment.Center,
		ui.Alignment.Center,
		vec2(30, 30):scale(generalLeaderboardSettings.store.leaderboardScale),
		false,
		COLOR.BLACK
	)

	pos.x = pos.x + 10 * generalLeaderboardSettings.store.leaderboardScale
	-- Desenha logo do carro
	if contentLeaderboardSettings.store.logoActive then
		pos.x = pos.x + 40 * generalLeaderboardSettings.store.leaderboardScale
		ui.setCursor(pos + vec2(0, 2.5):scale(generalLeaderboardSettings.store.leaderboardScale))
		ui.image(logoPath, vec2(28, 28):scale(generalLeaderboardSettings.store.leaderboardScale), ui.ImageFit.Fill)
	end
	-- Desenha logo do país
	if contentLeaderboardSettings.store.nationActive then
		pos.x = pos.x + 40 * generalLeaderboardSettings.store.leaderboardScale
		ui.setCursor(pos + vec2(0, 2.5):scale(generalLeaderboardSettings.store.leaderboardScale))
		ui.image(nationPath, vec2(28, 28):scale(generalLeaderboardSettings.store.leaderboardScale), ui.ImageFit.Fill)
	end

	-- Desenha nome do jogador
	pos.x = pos.x + 40 * generalLeaderboardSettings.store.leaderboardScale
	ui.setCursor(pos + vec2(0, 2.5):scale(generalLeaderboardSettings.store.leaderboardScale))
	ui.dwriteTextAligned(
		driverName,
		18 * generalLeaderboardSettings.store.leaderboardScale,
		ui.Alignment.Start,
		ui.Alignment.Center,
		vec2(200, 30):scale(generalLeaderboardSettings.store.leaderboardScale),
		false,
		color
	)

	pos.x = pos.x + 190 * generalLeaderboardSettings.store.leaderboardScale
	data.positionLenght = pos.x / generalLeaderboardSettings.store.leaderboardScale
	data.posX = data.posX + data.positionLenght
end

return position
