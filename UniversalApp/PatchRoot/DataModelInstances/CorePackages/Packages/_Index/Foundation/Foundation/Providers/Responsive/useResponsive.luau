-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("Foundation").Parent.React)
local ResponsiveContextModule = require(script.Parent.ResponsiveContext)

return function()
	-- upvalues: ReactModule (copy), ResponsiveContextModule (copy)
	return ReactModule.useContext(ResponsiveContextModule)
end