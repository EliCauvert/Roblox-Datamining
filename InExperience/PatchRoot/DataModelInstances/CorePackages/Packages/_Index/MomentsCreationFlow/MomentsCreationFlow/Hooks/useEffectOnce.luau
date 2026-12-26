-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ReactModule = require(script:FindFirstAncestor("MomentsCreationFlow").Parent.React)

return function(Callback, p1)
	-- upvalues: ReactModule (copy)
	local UseRefResult = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseRefResult (copy), Callback (copy)
		if p1 and not UseRefResult.current then
			Callback()
			UseRefResult.current = true
		end
	end, { p1 })
end