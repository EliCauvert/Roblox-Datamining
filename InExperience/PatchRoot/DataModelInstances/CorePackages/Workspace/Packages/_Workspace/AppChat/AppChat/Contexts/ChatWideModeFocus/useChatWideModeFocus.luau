-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("AppChat").Parent.React)
local ContextModule = require(script.Parent.Context)

return function()
	-- upvalues: ReactModule (copy), ContextModule (copy)
	return ReactModule.useContext(ContextModule)
end