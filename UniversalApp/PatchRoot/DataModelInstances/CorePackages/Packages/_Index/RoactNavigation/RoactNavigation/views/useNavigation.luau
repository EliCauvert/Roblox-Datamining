-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local ReactModule = require(script.Parent.Parent.Parent.React)
local NavigationContextModule = require(script.Parent.NavigationContext)

return function()
	-- upvalues: ReactModule (copy), NavigationContextModule (copy)
	return ReactModule.useContext(NavigationContextModule)
end