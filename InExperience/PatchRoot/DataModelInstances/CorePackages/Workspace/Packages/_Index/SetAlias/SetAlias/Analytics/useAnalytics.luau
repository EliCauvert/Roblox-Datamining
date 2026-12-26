-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SetAliasAnalyticsContextModule = require(script.Parent.SetAliasAnalyticsContext)
local React = require(script.Parent.Parent.dependencies).React

return function()
	-- upvalues: React (copy), SetAliasAnalyticsContextModule (copy)
	return React.useContext(SetAliasAnalyticsContextModule)
end