-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(p1, p2)
	return function(p3, p4)
		-- upvalues: p1 (copy), p2 (copy)
		if p3 == nil then
			p3 = p1
		end
		local Callback = p2[p4.type]
		
		if Callback then
			return Callback(p3, p4)
		else
			return p3
		end
	end
end