-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(p1)
	assert(type(p1) == "string", "Symbols must be created using a string name!")
	local Proxy = newproxy(true)
	
	getmetatable(Proxy).__tostring = function()
		-- upvalues: p1 (copy)
		return p1
	end
	
	return Proxy
end