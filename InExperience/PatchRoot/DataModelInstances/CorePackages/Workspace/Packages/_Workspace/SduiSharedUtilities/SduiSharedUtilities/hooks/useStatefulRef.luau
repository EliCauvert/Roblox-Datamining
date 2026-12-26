-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ReactModule = require(script:FindFirstAncestor("SduiSharedUtilities").Parent.React)

return function(Callback)
	-- upvalues: ReactModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	
	return UseStateResult, (ReactModule.useCallback(function(Current)
		-- upvalues: Callback (copy), UseStateResult2 (copy)
		if typeof(Callback) == "function" then
			Callback(Current)
		elseif typeof(Callback) == "table" then
			Callback.current = Current
		end
		UseStateResult2(Current)
	end, { Callback }))
end