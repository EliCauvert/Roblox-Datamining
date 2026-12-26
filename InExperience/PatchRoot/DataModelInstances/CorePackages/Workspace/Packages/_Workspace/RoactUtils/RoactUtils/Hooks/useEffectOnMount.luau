-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("RoactUtils").Parent.React)

return function(Callback)
	-- upvalues: ReactModule (copy)
	ReactModule.useEffect(function()
		-- upvalues: Callback (copy)
		Callback()
	end, {})
end