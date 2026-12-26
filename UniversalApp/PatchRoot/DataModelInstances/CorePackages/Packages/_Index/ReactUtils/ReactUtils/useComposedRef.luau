-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ReactModule = require(script:FindFirstAncestor("ReactUtils").Parent.React)

local function forwardRefValue(Callback: (any) -> (), Current) --[[ Line: 9 | Recovered 1 call inlined by the compiler ]]
	if type(Callback) == "function" then
		Callback(Current)
		
		return
	end
	if type(Callback) == "table" then
		Callback.current = Current
	end
end

return function(p1, Callback)
	-- upvalues: ReactModule (copy), forwardRefValue (copy)
	return (ReactModule.useCallback(function(Current)
		-- upvalues: p1 (copy), Callback (copy), forwardRefValue (upval)
		forwardRefValue(p1, Current)
		if type(Callback) == "function" then
			Callback(Current)
			
			return
		end
		if type(Callback) == "table" then
			Callback.current = Current
		end
	end, { p1, Callback }))
end