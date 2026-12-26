-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local EnumScreensModule = require(AppChat.EnumScreens)
local IsPlacementInExperienceFunction = require(AppChat.Contexts.ChatPlacementContext).isPlacementInExperience
local FFlagAppChatOnConsoles = require(Parent.SharedFlags).FFlagAppChatOnConsoles
local FFlagAppChatHidePrivacySettingsWithoutWebViewModule = require(AppChat.Flags.FFlagAppChatHidePrivacySettingsWithoutWebView)
local Set = {
	[EnumScreensModule.AddFriends] = true,
	[EnumScreensModule.PrivacySettings] = true,
	[EnumScreensModule.GameDetail] = true,
	[EnumScreensModule.ViewUserProfile] = true,
	[EnumScreensModule.Groups] = true
}
local Map = {
	[EnumScreensModule.Groups] = true,
	[EnumScreensModule.PrivacySettings] = FFlagAppChatHidePrivacySettingsWithoutWebViewModule
}

return function(p1, p2, Enabled): boolean
	-- upvalues: IsPlacementInExperienceFunction (copy), Set (copy), FFlagAppChatOnConsoles (copy), Map (copy)
	return (not IsPlacementInExperienceFunction(p2) or not Set[p1]) and (not FFlagAppChatOnConsoles or Enabled ~= false or not Map[p1])
end