-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ReactModule = require(script:FindFirstAncestor("Groups").Parent.React)

return function(Current, Callback)
	-- upvalues: ReactModule (copy)
	local UseRefResult = ReactModule.useRef(Current)
	ReactModule.useEffect(function()
		-- upvalues: Current (copy), UseRefResult (copy), Callback (copy)
		if Current ~= UseRefResult.current then
			UseRefResult.current = Current
			Callback()
		end
	end, { Current, Callback })
end