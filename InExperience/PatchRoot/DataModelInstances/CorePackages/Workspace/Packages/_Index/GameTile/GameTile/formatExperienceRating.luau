-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(p1, p2, p3, p4)
	if p1 + p2 == 0 then
		return p3 or "--"
	else
		local Rounded = math.round(p1 / (p1 + p2) * 100)
		
		return if p4 then `{Rounded}%` else tostring(Rounded)
	end
end