-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Colors = require(ExpChat.Parent.UIBlox).App.Style.Colors
local ChatWindowBackgroundColor3 = require(ExpChat.Config).ChatWindowBackgroundColor3

return {
	getBackgroundColor = function(Frame: Frame, p1)
		-- upvalues: ChatWindowBackgroundColor3 (copy), Colors (copy)
		if Frame.BackgroundColor3 == ChatWindowBackgroundColor3 then
			return Colors.Flint:Lerp(Frame.BackgroundColor3, p1.preferredTransparency)
		else
			return Frame.BackgroundColor3
		end
	end,
	getBackgroundTransparency = function(Frame, p1)
		return Frame.BackgroundTransparency * p1.preferredTransparency
	end
}