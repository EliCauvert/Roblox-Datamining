-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("ProfileShareLinks").Parent
local DashModule = require(Parent.Dash)
local EventTypes = require(Parent.SocialLuaAnalytics).Analytics.Enums.EventTypes
local EventNamesModule = require(script.Parent.EventNames)

return {
	[EventNamesModule.ProfileShareLinkActivated] = {
		context = "",
		eventType = EventTypes.ButtonClick,
		additionalInfo = { btn = EventNamesModule.ProfileShareLinkActivated },
		formatRulesForAdditionalInfo = {
			context = DashModule.identity,
			shareType = DashModule.identity,
			stamp = DashModule.identity
		}
	}
}