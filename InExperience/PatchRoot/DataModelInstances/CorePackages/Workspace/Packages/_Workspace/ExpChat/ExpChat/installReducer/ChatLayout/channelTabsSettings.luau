-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local RoduxModule = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local ConfigModule = require(ExpChat.Config)
local Actions = ExpChat.Actions

return RoduxModule.createReducer({
	BackgroundTransparency = ConfigModule.ChannelTabsSettings.BackgroundTransparency,
	BackgroundColor3 = ConfigModule.ChannelTabsSettings.BackgroundColor3,
	HoverBackgroundColor3 = ConfigModule.ChannelTabsSettings.HoverBackgroundColor3,
	FontFace = ConfigModule.ChannelTabsSettings.FontFace,
	TextSize = ConfigModule.ChannelTabsSettings.TextSize,
	TextColor3 = ConfigModule.ChannelTabsSettings.TextColor3,
	SelectedTabTextColor3 = ConfigModule.ChannelTabsSettings.SelectedTabTextColor3,
	TextStrokeColor3 = ConfigModule.ChannelTabsSettings.TextStrokeColor3,
	TextStrokeTransparency = ConfigModule.ChannelTabsSettings.TextStrokeTransparency
}, {
	[require(Actions.ConfigurationObjectsLoaded).name] = function(p1, p2)
		-- upvalues: Dictionary (copy)
		return Dictionary.join(p1, p2.channelTabsSettings)
	end,
	[require(Actions.ChannelTabsSettingsChanged).name] = function(p1, p2)
		-- upvalues: Dictionary (copy)
		if p1[p2.property] then
			return Dictionary.join(p1, { [p2.property] = p2.value })
		else
			return p1
		end
	end
})