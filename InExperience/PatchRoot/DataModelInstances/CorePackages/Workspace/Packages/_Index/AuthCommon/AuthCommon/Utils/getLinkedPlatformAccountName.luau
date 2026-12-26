-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return function(p1)
	local PlatformAccountName = p1.getPlatformAccountName()
	
	return if PlatformAccountName and p1.getUseSingleSignOn() then PlatformAccountName else nil
end