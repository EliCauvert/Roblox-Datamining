-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local React = require(script.Parent.Parent.dependencies).React
local DiscoverabilityModalAnalyticsContextModule = require(script.Parent.DiscoverabilityModalAnalyticsContext)

return function()
	-- upvalues: React (copy), DiscoverabilityModalAnalyticsContextModule (copy)
	return React.useContext(DiscoverabilityModalAnalyticsContextModule)
end