-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local RoduxModule = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local ConfigModule = require(ExpChat.Config)
local Actions = ExpChat.Actions

return RoduxModule.createReducer({
	HeightScale = 1,
	WidthScale = 1,
	Font = ConfigModule.ChatWindowFont,
	TextColor3 = ConfigModule.ChatWindowTextColor3,
	TextSize = ConfigModule.ChatWindowTextSize,
	TextStrokeColor3 = ConfigModule.ChatWindowTextStrokeColor,
	TextStrokeTransparency = ConfigModule.ChatWindowTextStrokeTransparency,
	BackgroundColor3 = ConfigModule.ChatWindowBackgroundColor3,
	BackgroundTransparency = ConfigModule.ChatWindowBackgroundTransparency,
	SpatialPanelTextSize = ConfigModule.ChatWindowSpatialPanelTextSize
}, {
	[require(Actions.ConfigurationObjectsLoaded).name] = function(p1, p2)
		-- upvalues: Dictionary (copy)
		return Dictionary.join(p1, p2.chatWindowSettings)
	end,
	[require(Actions.ChatWindowSettingsChanged).name] = function(p1, p2)
		-- upvalues: Dictionary (copy)
		if p1[p2.property] then
			return Dictionary.join(p1, { [p2.property] = p2.value })
		else
			return p1
		end
	end
})