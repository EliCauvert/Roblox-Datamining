-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local RoactModule = require(Parent.Roact)
local Analytics = require(Parent.Analytics).Analytics
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local RoactChatAnalyticsModule = require(script.Parent.RoactChatAnalytics)
local AnalyticsContextModule = require(AppChat.LegacyAnalytics.AnalyticsContext)

return function(p1)
	-- upvalues: Analytics (copy), RbxAnalyticsService (copy), RoactModule (copy), AnalyticsContextModule (copy), RoactChatAnalyticsModule (copy)
	return RoactModule.createElement(AnalyticsContextModule.Provider, {
		value = RoactChatAnalyticsModule.new(Analytics.new(RbxAnalyticsService), p1.localUserId)
	}, RoactModule.oneChild(p1[RoactModule.Children]))
end