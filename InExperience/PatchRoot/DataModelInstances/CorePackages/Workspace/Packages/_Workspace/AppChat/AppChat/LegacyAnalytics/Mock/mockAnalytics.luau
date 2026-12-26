-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local RoactModule = require(script:FindFirstAncestor("AppChat").Parent.Roact)
local MockAnalyticsProviderModule = require(script.Parent.MockAnalyticsProvider)

return function(AnalyticsElement)
	-- upvalues: RoactModule (copy), MockAnalyticsProviderModule (copy)
	return RoactModule.createElement(MockAnalyticsProviderModule, {}, { AnalyticsElement = AnalyticsElement })
end