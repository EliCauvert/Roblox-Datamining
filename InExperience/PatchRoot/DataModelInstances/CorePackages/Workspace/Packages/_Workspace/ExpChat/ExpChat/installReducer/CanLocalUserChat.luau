-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Actions = ExpChat.Actions

return require(ExpChat.Parent.Rodux).createReducer(false, {
	[require(Actions.ChatPrivacySettingsReceived).name] = function(_, p1)
		return p1.canUserChat
	end,
	[require(Actions.ChatPrivacySettingsFetchFailed).name] = function(_, _): boolean
		return false
	end
})