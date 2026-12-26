-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(p1, p2)
	local p3 = p1 or {}
	
	if (p2 == "POST" or p2 == "PATCH") and not p3["Content-Type"] then
		p3["Content-Type"] = "application/json"
	end
	return p3
end