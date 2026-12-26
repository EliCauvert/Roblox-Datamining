-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ReactModule = require(script:FindFirstAncestor("AppChat").Parent.React)

return function(p1)
	-- upvalues: ReactModule (copy)
	local UseRefResult = ReactModule.useRef(p1)
	
	return ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy)
		return UseRefResult.current
	end, {}), (ReactModule.useCallback(function(Callback)
		-- upvalues: UseRefResult (copy)
		if typeof(Callback) == "function" then
			UseRefResult.current = Callback(UseRefResult.current)
		else
			UseRefResult.current = Callback
		end
	end, {}))
end