-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ReactModule = require(script:FindFirstAncestor("PlayerContextualMenu").Parent.React)
local HttpRequestContextModule = require(script.Parent.HttpRequestContext)

return function()
	-- upvalues: ReactModule (copy), HttpRequestContextModule (copy)
	return ReactModule.useContext(HttpRequestContextModule)
end