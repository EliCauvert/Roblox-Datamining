-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local ReactModule = require(Parent.React)

return function(Callback)
	-- upvalues: UseDispatchFunction (copy), ReactModule (copy)
	local UseDispatchResult = UseDispatchFunction()
	
	return ReactModule.useMemo(function()
		-- upvalues: Callback (copy), UseDispatchResult (copy)
		return Callback(UseDispatchResult)
	end, { UseDispatchResult, Callback })
end