-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local RoactModule = require(script:FindFirstAncestor("AppChat").Parent.Roact)
local AnalyticsConsumerModule = require(script.Parent.AnalyticsConsumer)

return function(Callback)
	-- upvalues: RoactModule (copy), AnalyticsConsumerModule (copy)
	assert(type(Callback) == "function", "Expect renderCallback to be a function.")
	
	return RoactModule.createElement(AnalyticsConsumerModule, { render = Callback })
end