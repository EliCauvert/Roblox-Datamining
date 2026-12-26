-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ReactModule = require(script:FindFirstAncestor("ReactUtils").Parent.React)

return function(p1, Callback)
	-- upvalues: ReactModule (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseResult = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult1 (copy), UseRefResult (copy), Callback (copy)
		if UseRefResult1.current then
			UseRefResult1.current()
			UseRefResult1.current = nil
		end
		if Current then
			UseRefResult.current = Current
			UseRefResult1.current = Callback(Current)
		end
	end, { Callback })
	ReactModule.useImperativeHandle(p1, function()
		-- upvalues: UseRefResult (copy)
		return UseRefResult.current
	end)
	
	return UseResult
end