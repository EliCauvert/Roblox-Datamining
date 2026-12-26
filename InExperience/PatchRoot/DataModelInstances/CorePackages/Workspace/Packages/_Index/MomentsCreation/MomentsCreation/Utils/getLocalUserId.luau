-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return function(p1)
	local LocalPlayer = p1.LocalPlayer
	
	return if LocalPlayer then tostring(LocalPlayer.UserId) else nil
end