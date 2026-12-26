-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactUtils = script:FindFirstAncestor("ReactUtils")
local ReactModule = require(ReactUtils.Parent.React)
local UseRefToStateModule = require(ReactUtils.useRefToState)

return function(p1)
	-- upvalues: UseRefToStateModule (copy), ReactModule (copy)
	local UseRefToStateModuleResult = UseRefToStateModule(p1)
	
	return ReactModule.useCallback(function(...)
		-- upvalues: UseRefToStateModuleResult (copy)
		return UseRefToStateModuleResult.current(...)
	end, {})
end