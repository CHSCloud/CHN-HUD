local window = require("common.window")
local rect = require("src.ui.background.rect")
local button = {}

--- @param pos vec2
--- @param text string
--- @param focused? boolean
function button.main(pos, text, focused)
	local lenght = ui.measureDWriteText(text, 12).x + 20
	local output = false
	local color = COLOR.WHITE
	local textColor = COLOR.BLACK

	if focused == nil then
		focused = ui.windowFocused(ui.FocusedFlags.RootWindow)
	end

	if window.isMouseInWindow(ui.mouseLocalPos(), pos.x, pos.x + lenght, pos.y, pos.y + 25) then
		color = USER_UI.accentColor
		textColor = COLOR.WHITE
		ui.setMouseCursor(ui.MouseCursor.Hand)
	end

	rect.drawRectRounded(pos, pos + vec2(lenght, 25), color, 5, 20)
	ui.setCursor(pos)
	ui.dwriteTextAligned(text, 12, ui.Alignment.Center, ui.Alignment.Center, vec2(lenght, 25), false, textColor)

	ui.setCursor(pos)
	ui.invisibleButton("##" .. text, vec2(lenght, 25), ui.ButtonFlags.PressedOnClick)
	if ui.itemClicked(ui.MouseButton.Left) and focused then
		output = true
	end
	return output
end

return button
