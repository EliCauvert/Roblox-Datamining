-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("RoactUtils").Parent.React)
local UseStoreModule = require(script.Parent.useStore)

return function()
	-- upvalues: UseStoreModule (copy), ReactModule (copy)
	local UseStoreModuleResult = UseStoreModule()
	
	return (ReactModule.useCallback(function(...)
		-- upvalues: UseStoreModuleResult (copy)
		return UseStoreModuleResult:dispatch(...)
	end, { UseStoreModuleResult }))
end