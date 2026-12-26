-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("Foundation").Parent.React)
local ListContextModule = require(script.Parent.ListContext)

return function()
	-- upvalues: ReactModule (copy), ListContextModule (copy)
	return ReactModule.useContext(ListContextModule)
end