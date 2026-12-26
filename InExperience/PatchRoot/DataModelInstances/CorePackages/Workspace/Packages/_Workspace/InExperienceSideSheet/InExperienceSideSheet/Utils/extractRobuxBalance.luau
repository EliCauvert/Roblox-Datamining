-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(p1)
	if typeof(p1) == "table" then
		local Robux = p1.robux or p1.Robux
		
		if typeof(Robux) == "number" then
			return Robux
		end
	end
	return nil
end