-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(p1, p2)
	if p1 and p1 ~= "" then
		return p1
	else
		return string.format("rbxthumb://type=GameIcon&id=%s&w=150&h=150", (tostring(p2)))
	end
end