-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(...)
	local List = { ... }
	
	return function(Current)
		-- upvalues: List (copy)
		for _, Value in List do
			if type(Value) == "function" then
				Value(Current)
			elseif type(Value) == "table" then
				Value.current = Current
			end
		end
	end
end