-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return function(p1)
	if typeof(p1) == "Font" then
		return true
	else
		return false, `expected Font, got {p1}`
	end
end