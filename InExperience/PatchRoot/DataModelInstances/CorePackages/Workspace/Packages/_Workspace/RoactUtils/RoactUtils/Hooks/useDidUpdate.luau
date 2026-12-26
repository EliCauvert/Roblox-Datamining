-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ReactModule = require(script:FindFirstAncestor("RoactUtils").Parent.React)

return function(Callback)
	-- upvalues: ReactModule (copy)
	local UseRefResult = ReactModule.useRef(false)
	local UseRefResult1 = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), UseRefResult1 (copy), Callback (copy)
		if not UseRefResult.current then
			UseRefResult.current = true
			
			return
		end
		if not UseRefResult1.current then
			UseRefResult1.current = true
		end
		if Callback then
			Callback()
		end
	end)
	
	return UseRefResult1
end