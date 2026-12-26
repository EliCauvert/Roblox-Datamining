-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local RoactModule = require(Parent.Roact)
local Analytics = require(Parent.Analytics).Analytics
local RoactChatAnalyticsModule = require(script.Parent.Parent.RoactChatAnalytics)
local AnalyticsContextModule = require(script.Parent.Parent.AnalyticsContext)

return function(p1)
	-- upvalues: Analytics (copy), RoactModule (copy), AnalyticsContextModule (copy), RoactChatAnalyticsModule (copy)
	local MockResult = Analytics.mock()
	
	return RoactModule.createElement(AnalyticsContextModule.Provider, {
		value = RoactChatAnalyticsModule.new(MockResult, (tostring(math.random(999999999))))
	}, RoactModule.oneChild(p1[RoactModule.Children]))
end